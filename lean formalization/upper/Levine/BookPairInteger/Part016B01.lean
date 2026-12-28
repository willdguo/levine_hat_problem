import Levine.BookPairNumbers.Part016
import Levine.BookPairPriceData.Part016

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

private theorem w0058_0000_piece0 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 0=true := by decide +kernel
private theorem w0058_0000_piece1 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 1=true := by decide +kernel
private theorem w0058_0000_piece2 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 2=true := by decide +kernel
private theorem w0058_0000_piece3 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 3=true := by decide +kernel
private theorem w0058_0000_piece4 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 4=true := by decide +kernel
private theorem w0058_0000_piece5 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 5=true := by decide +kernel
private theorem w0058_0000_piece6 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 6=true := by decide +kernel
private theorem w0058_0000_piece7 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 7=true := by decide +kernel
private theorem w0058_0000 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0058_0000_piece0 w0058_0000_piece1) (join_windows (step := 12) (j := 1) w0058_0000_piece2 w0058_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0058_0000_piece4 w0058_0000_piece5) (join_windows (step := 12) (j := 3) w0058_0000_piece6 w0058_0000_piece7)))

private theorem w0058_0001_piece8 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 8=true := by decide +kernel
private theorem w0058_0001_piece9 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 9=true := by decide +kernel
private theorem w0058_0001_piece10 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 10=true := by decide +kernel
private theorem w0058_0001_piece11 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 11=true := by decide +kernel
private theorem w0058_0001_piece12 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 12=true := by decide +kernel
private theorem w0058_0001_piece13 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 13=true := by decide +kernel
private theorem w0058_0001_piece14 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 14=true := by decide +kernel
private theorem w0058_0001_piece15 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 15=true := by decide +kernel
private theorem w0058_0001 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0058_0001_piece8 w0058_0001_piece9) (join_windows (step := 12) (j := 5) w0058_0001_piece10 w0058_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0058_0001_piece12 w0058_0001_piece13) (join_windows (step := 12) (j := 7) w0058_0001_piece14 w0058_0001_piece15)))

private theorem w0058_0002_piece16 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 16=true := by decide +kernel
private theorem w0058_0002_piece17 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 17=true := by decide +kernel
private theorem w0058_0002_piece18 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 18=true := by decide +kernel
private theorem w0058_0002_piece19 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 19=true := by decide +kernel
private theorem w0058_0002_piece20 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 20=true := by decide +kernel
private theorem w0058_0002_piece21 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 21=true := by decide +kernel
private theorem w0058_0002_piece22 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 22=true := by decide +kernel
private theorem w0058_0002_piece23 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 23=true := by decide +kernel
private theorem w0058_0002 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0058_0002_piece16 w0058_0002_piece17) (join_windows (step := 12) (j := 9) w0058_0002_piece18 w0058_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0058_0002_piece20 w0058_0002_piece21) (join_windows (step := 12) (j := 11) w0058_0002_piece22 w0058_0002_piece23)))

private theorem w0058_0003_piece24 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 24=true := by decide +kernel
private theorem w0058_0003_piece25 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 25=true := by decide +kernel
private theorem w0058_0003_piece26 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 26=true := by decide +kernel
private theorem w0058_0003_piece27 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 27=true := by decide +kernel
private theorem w0058_0003_piece28 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 28=true := by decide +kernel
private theorem w0058_0003_piece29 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 29=true := by decide +kernel
private theorem w0058_0003_piece30 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 30=true := by decide +kernel
private theorem w0058_0003_piece31 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 31=true := by decide +kernel
private theorem w0058_0003 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0058_0003_piece24 w0058_0003_piece25) (join_windows (step := 12) (j := 13) w0058_0003_piece26 w0058_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0058_0003_piece28 w0058_0003_piece29) (join_windows (step := 12) (j := 15) w0058_0003_piece30 w0058_0003_piece31)))

private theorem w0058_0004_piece32 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 32=true := by decide +kernel
private theorem w0058_0004_piece33 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 33=true := by decide +kernel
private theorem w0058_0004_piece34 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 34=true := by decide +kernel
private theorem w0058_0004_piece35 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 35=true := by decide +kernel
private theorem w0058_0004_piece36 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 36=true := by decide +kernel
private theorem w0058_0004_piece37 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 37=true := by decide +kernel
private theorem w0058_0004_piece38 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 38=true := by decide +kernel
private theorem w0058_0004_piece39 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 39=true := by decide +kernel
private theorem w0058_0004 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0058_0004_piece32 w0058_0004_piece33) (join_windows (step := 12) (j := 17) w0058_0004_piece34 w0058_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0058_0004_piece36 w0058_0004_piece37) (join_windows (step := 12) (j := 19) w0058_0004_piece38 w0058_0004_piece39)))

private theorem w0058_0005_piece40 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 40=true := by decide +kernel
private theorem w0058_0005_piece41 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 41=true := by decide +kernel
private theorem w0058_0005_piece42 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 42=true := by decide +kernel
private theorem w0058_0005_piece43 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 43=true := by decide +kernel
private theorem w0058_0005_piece44 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 44=true := by decide +kernel
private theorem w0058_0005_piece45 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 45=true := by decide +kernel
private theorem w0058_0005_piece46 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 46=true := by decide +kernel
private theorem w0058_0005_piece47 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 47=true := by decide +kernel
private theorem w0058_0005 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0058_0005_piece40 w0058_0005_piece41) (join_windows (step := 12) (j := 21) w0058_0005_piece42 w0058_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0058_0005_piece44 w0058_0005_piece45) (join_windows (step := 12) (j := 23) w0058_0005_piece46 w0058_0005_piece47)))

private theorem w0058_0006_piece48 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 48=true := by decide +kernel
private theorem w0058_0006_piece49 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 49=true := by decide +kernel
private theorem w0058_0006_piece50 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 50=true := by decide +kernel
private theorem w0058_0006_piece51 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 51=true := by decide +kernel
private theorem w0058_0006_piece52 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 52=true := by decide +kernel
private theorem w0058_0006_piece53 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 53=true := by decide +kernel
private theorem w0058_0006_piece54 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 54=true := by decide +kernel
private theorem w0058_0006_piece55 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 55=true := by decide +kernel
private theorem w0058_0006 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0058_0006_piece48 w0058_0006_piece49) (join_windows (step := 12) (j := 25) w0058_0006_piece50 w0058_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0058_0006_piece52 w0058_0006_piece53) (join_windows (step := 12) (j := 27) w0058_0006_piece54 w0058_0006_piece55)))

private theorem w0058_0007_piece56 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 56=true := by decide +kernel
private theorem w0058_0007_piece57 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 57=true := by decide +kernel
private theorem w0058_0007_piece58 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 58=true := by decide +kernel
private theorem w0058_0007_piece59 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 59=true := by decide +kernel
private theorem w0058_0007_piece60 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 60=true := by decide +kernel
private theorem w0058_0007_piece61 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 61=true := by decide +kernel
private theorem w0058_0007_piece62 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 62=true := by decide +kernel
private theorem w0058_0007_piece63 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 63=true := by decide +kernel
private theorem w0058_0007 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0058_0007_piece56 w0058_0007_piece57) (join_windows (step := 12) (j := 29) w0058_0007_piece58 w0058_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0058_0007_piece60 w0058_0007_piece61) (join_windows (step := 12) (j := 31) w0058_0007_piece62 w0058_0007_piece63)))

private theorem w0058_0008_piece64 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 64=true := by decide +kernel
private theorem w0058_0008_piece65 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 65=true := by decide +kernel
private theorem w0058_0008_piece66 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 66=true := by decide +kernel
private theorem w0058_0008_piece67 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 67=true := by decide +kernel
private theorem w0058_0008_piece68 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 68=true := by decide +kernel
private theorem w0058_0008_piece69 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 69=true := by decide +kernel
private theorem w0058_0008_piece70 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 70=true := by decide +kernel
private theorem w0058_0008_piece71 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 71=true := by decide +kernel
private theorem w0058_0008 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0058_0008_piece64 w0058_0008_piece65) (join_windows (step := 12) (j := 33) w0058_0008_piece66 w0058_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0058_0008_piece68 w0058_0008_piece69) (join_windows (step := 12) (j := 35) w0058_0008_piece70 w0058_0008_piece71)))

private theorem w0058_0009_piece72 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 72=true := by decide +kernel
private theorem w0058_0009_piece73 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 73=true := by decide +kernel
private theorem w0058_0009_piece74 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 74=true := by decide +kernel
private theorem w0058_0009_piece75 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 75=true := by decide +kernel
private theorem w0058_0009_piece76 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 76=true := by decide +kernel
private theorem w0058_0009_piece77 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 77=true := by decide +kernel
private theorem w0058_0009_piece78 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 78=true := by decide +kernel
private theorem w0058_0009_piece79 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 79=true := by decide +kernel
private theorem w0058_0009 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0058_0009_piece72 w0058_0009_piece73) (join_windows (step := 12) (j := 37) w0058_0009_piece74 w0058_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0058_0009_piece76 w0058_0009_piece77) (join_windows (step := 12) (j := 39) w0058_0009_piece78 w0058_0009_piece79)))

private theorem w0058_0010_piece80 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 80=true := by decide +kernel
private theorem w0058_0010_piece81 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 81=true := by decide +kernel
private theorem w0058_0010_piece82 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 82=true := by decide +kernel
private theorem w0058_0010_piece83 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 83=true := by decide +kernel
private theorem w0058_0010_piece84 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 84=true := by decide +kernel
private theorem w0058_0010_piece85 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 85=true := by decide +kernel
private theorem w0058_0010_piece86 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 86=true := by decide +kernel
private theorem w0058_0010_piece87 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 87=true := by decide +kernel
private theorem w0058_0010 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0058_0010_piece80 w0058_0010_piece81) (join_windows (step := 12) (j := 41) w0058_0010_piece82 w0058_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0058_0010_piece84 w0058_0010_piece85) (join_windows (step := 12) (j := 43) w0058_0010_piece86 w0058_0010_piece87)))

private theorem w0058_0011_piece88 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 88=true := by decide +kernel
private theorem w0058_0011_piece89 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 89=true := by decide +kernel
private theorem w0058_0011_piece90 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 90=true := by decide +kernel
private theorem w0058_0011_piece91 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 91=true := by decide +kernel
private theorem w0058_0011_piece92 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 92=true := by decide +kernel
private theorem w0058_0011_piece93 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 93=true := by decide +kernel
private theorem w0058_0011_piece94 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 94=true := by decide +kernel
private theorem w0058_0011_piece95 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 95=true := by decide +kernel
private theorem w0058_0011 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0058_0011_piece88 w0058_0011_piece89) (join_windows (step := 12) (j := 45) w0058_0011_piece90 w0058_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0058_0011_piece92 w0058_0011_piece93) (join_windows (step := 12) (j := 47) w0058_0011_piece94 w0058_0011_piece95)))

private theorem w0058_0012_piece96 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 96=true := by decide +kernel
private theorem w0058_0012_piece97 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 97=true := by decide +kernel
private theorem w0058_0012_piece98 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 98=true := by decide +kernel
private theorem w0058_0012_piece99 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 99=true := by decide +kernel
private theorem w0058_0012_piece100 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 100=true := by decide +kernel
private theorem w0058_0012_piece101 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 101=true := by decide +kernel
private theorem w0058_0012_piece102 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 102=true := by decide +kernel
private theorem w0058_0012_piece103 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 103=true := by decide +kernel
private theorem w0058_0012 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0058_0012_piece96 w0058_0012_piece97) (join_windows (step := 12) (j := 49) w0058_0012_piece98 w0058_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0058_0012_piece100 w0058_0012_piece101) (join_windows (step := 12) (j := 51) w0058_0012_piece102 w0058_0012_piece103)))

private theorem w0058_0013_piece104 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 104=true := by decide +kernel
private theorem w0058_0013_piece105 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 105=true := by decide +kernel
private theorem w0058_0013_piece106 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 106=true := by decide +kernel
private theorem w0058_0013_piece107 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 107=true := by decide +kernel
private theorem w0058_0013_piece108 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 108=true := by decide +kernel
private theorem w0058_0013_piece109 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 109=true := by decide +kernel
private theorem w0058_0013_piece110 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 110=true := by decide +kernel
private theorem w0058_0013_piece111 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 12 111=true := by decide +kernel
private theorem w0058_0013 : Machine.window 12 0 Numbers.base0058 PriceData.ledger0058 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0058_0013_piece104 w0058_0013_piece105) (join_windows (step := 12) (j := 53) w0058_0013_piece106 w0058_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0058_0013_piece108 w0058_0013_piece109) (join_windows (step := 12) (j := 55) w0058_0013_piece110 w0058_0013_piece111)))

theorem batch0058_0000 : Machine.batch 12 0 Numbers.base0058 PriceData.ledger0058 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0058_0000) w0058_0001) w0058_0002) w0058_0003) w0058_0004) w0058_0005) w0058_0006) w0058_0007) w0058_0008) w0058_0009) w0058_0010) w0058_0011) w0058_0012) w0058_0013)

private theorem w0060_0000_piece0 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 0=true := by decide +kernel
private theorem w0060_0000_piece1 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 1=true := by decide +kernel
private theorem w0060_0000_piece2 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 2=true := by decide +kernel
private theorem w0060_0000_piece3 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 3=true := by decide +kernel
private theorem w0060_0000_piece4 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 4=true := by decide +kernel
private theorem w0060_0000_piece5 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 5=true := by decide +kernel
private theorem w0060_0000_piece6 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 6=true := by decide +kernel
private theorem w0060_0000_piece7 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 7=true := by decide +kernel
private theorem w0060_0000 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0060_0000_piece0 w0060_0000_piece1) (join_windows (step := 12) (j := 1) w0060_0000_piece2 w0060_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0060_0000_piece4 w0060_0000_piece5) (join_windows (step := 12) (j := 3) w0060_0000_piece6 w0060_0000_piece7)))

private theorem w0060_0001_piece8 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 8=true := by decide +kernel
private theorem w0060_0001_piece9 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 9=true := by decide +kernel
private theorem w0060_0001_piece10 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 10=true := by decide +kernel
private theorem w0060_0001_piece11 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 11=true := by decide +kernel
private theorem w0060_0001_piece12 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 12=true := by decide +kernel
private theorem w0060_0001_piece13 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 13=true := by decide +kernel
private theorem w0060_0001_piece14 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 14=true := by decide +kernel
private theorem w0060_0001_piece15 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 15=true := by decide +kernel
private theorem w0060_0001 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0060_0001_piece8 w0060_0001_piece9) (join_windows (step := 12) (j := 5) w0060_0001_piece10 w0060_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0060_0001_piece12 w0060_0001_piece13) (join_windows (step := 12) (j := 7) w0060_0001_piece14 w0060_0001_piece15)))

private theorem w0060_0002_piece16 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 16=true := by decide +kernel
private theorem w0060_0002_piece17 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 17=true := by decide +kernel
private theorem w0060_0002_piece18 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 18=true := by decide +kernel
private theorem w0060_0002_piece19 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 19=true := by decide +kernel
private theorem w0060_0002_piece20 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 20=true := by decide +kernel
private theorem w0060_0002_piece21 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 21=true := by decide +kernel
private theorem w0060_0002_piece22 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 22=true := by decide +kernel
private theorem w0060_0002_piece23 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 23=true := by decide +kernel
private theorem w0060_0002 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0060_0002_piece16 w0060_0002_piece17) (join_windows (step := 12) (j := 9) w0060_0002_piece18 w0060_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0060_0002_piece20 w0060_0002_piece21) (join_windows (step := 12) (j := 11) w0060_0002_piece22 w0060_0002_piece23)))

private theorem w0060_0003_piece24 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 24=true := by decide +kernel
private theorem w0060_0003_piece25 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 25=true := by decide +kernel
private theorem w0060_0003_piece26 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 26=true := by decide +kernel
private theorem w0060_0003_piece27 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 27=true := by decide +kernel
private theorem w0060_0003_piece28 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 28=true := by decide +kernel
private theorem w0060_0003_piece29 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 29=true := by decide +kernel
private theorem w0060_0003_piece30 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 30=true := by decide +kernel
private theorem w0060_0003_piece31 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 31=true := by decide +kernel
private theorem w0060_0003 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0060_0003_piece24 w0060_0003_piece25) (join_windows (step := 12) (j := 13) w0060_0003_piece26 w0060_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0060_0003_piece28 w0060_0003_piece29) (join_windows (step := 12) (j := 15) w0060_0003_piece30 w0060_0003_piece31)))

private theorem w0060_0004_piece32 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 32=true := by decide +kernel
private theorem w0060_0004_piece33 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 33=true := by decide +kernel
private theorem w0060_0004_piece34 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 34=true := by decide +kernel
private theorem w0060_0004_piece35 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 35=true := by decide +kernel
private theorem w0060_0004_piece36 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 36=true := by decide +kernel
private theorem w0060_0004_piece37 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 37=true := by decide +kernel
private theorem w0060_0004_piece38 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 38=true := by decide +kernel
private theorem w0060_0004_piece39 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 39=true := by decide +kernel
private theorem w0060_0004 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0060_0004_piece32 w0060_0004_piece33) (join_windows (step := 12) (j := 17) w0060_0004_piece34 w0060_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0060_0004_piece36 w0060_0004_piece37) (join_windows (step := 12) (j := 19) w0060_0004_piece38 w0060_0004_piece39)))

private theorem w0060_0005_piece40 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 40=true := by decide +kernel
private theorem w0060_0005_piece41 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 41=true := by decide +kernel
private theorem w0060_0005_piece42 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 42=true := by decide +kernel
private theorem w0060_0005_piece43 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 43=true := by decide +kernel
private theorem w0060_0005_piece44 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 44=true := by decide +kernel
private theorem w0060_0005_piece45 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 45=true := by decide +kernel
private theorem w0060_0005_piece46 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 46=true := by decide +kernel
private theorem w0060_0005_piece47 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 47=true := by decide +kernel
private theorem w0060_0005 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0060_0005_piece40 w0060_0005_piece41) (join_windows (step := 12) (j := 21) w0060_0005_piece42 w0060_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0060_0005_piece44 w0060_0005_piece45) (join_windows (step := 12) (j := 23) w0060_0005_piece46 w0060_0005_piece47)))

private theorem w0060_0006_piece48 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 48=true := by decide +kernel
private theorem w0060_0006_piece49 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 49=true := by decide +kernel
private theorem w0060_0006_piece50 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 50=true := by decide +kernel
private theorem w0060_0006_piece51 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 51=true := by decide +kernel
private theorem w0060_0006_piece52 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 52=true := by decide +kernel
private theorem w0060_0006_piece53 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 53=true := by decide +kernel
private theorem w0060_0006_piece54 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 54=true := by decide +kernel
private theorem w0060_0006_piece55 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 55=true := by decide +kernel
private theorem w0060_0006 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0060_0006_piece48 w0060_0006_piece49) (join_windows (step := 12) (j := 25) w0060_0006_piece50 w0060_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0060_0006_piece52 w0060_0006_piece53) (join_windows (step := 12) (j := 27) w0060_0006_piece54 w0060_0006_piece55)))

private theorem w0060_0007_piece56 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 56=true := by decide +kernel
private theorem w0060_0007_piece57 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 57=true := by decide +kernel
private theorem w0060_0007_piece58 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 58=true := by decide +kernel
private theorem w0060_0007_piece59 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 59=true := by decide +kernel
private theorem w0060_0007_piece60 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 60=true := by decide +kernel
private theorem w0060_0007_piece61 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 61=true := by decide +kernel
private theorem w0060_0007_piece62 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 62=true := by decide +kernel
private theorem w0060_0007_piece63 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 63=true := by decide +kernel
private theorem w0060_0007 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0060_0007_piece56 w0060_0007_piece57) (join_windows (step := 12) (j := 29) w0060_0007_piece58 w0060_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0060_0007_piece60 w0060_0007_piece61) (join_windows (step := 12) (j := 31) w0060_0007_piece62 w0060_0007_piece63)))

private theorem w0060_0008_piece64 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 64=true := by decide +kernel
private theorem w0060_0008_piece65 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 65=true := by decide +kernel
private theorem w0060_0008_piece66 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 66=true := by decide +kernel
private theorem w0060_0008_piece67 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 67=true := by decide +kernel
private theorem w0060_0008_piece68 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 68=true := by decide +kernel
private theorem w0060_0008_piece69 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 69=true := by decide +kernel
private theorem w0060_0008_piece70 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 70=true := by decide +kernel
private theorem w0060_0008_piece71 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 71=true := by decide +kernel
private theorem w0060_0008 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0060_0008_piece64 w0060_0008_piece65) (join_windows (step := 12) (j := 33) w0060_0008_piece66 w0060_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0060_0008_piece68 w0060_0008_piece69) (join_windows (step := 12) (j := 35) w0060_0008_piece70 w0060_0008_piece71)))

private theorem w0060_0009_piece72 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 72=true := by decide +kernel
private theorem w0060_0009_piece73 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 73=true := by decide +kernel
private theorem w0060_0009_piece74 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 74=true := by decide +kernel
private theorem w0060_0009_piece75 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 75=true := by decide +kernel
private theorem w0060_0009_piece76 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 76=true := by decide +kernel
private theorem w0060_0009_piece77 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 77=true := by decide +kernel
private theorem w0060_0009_piece78 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 78=true := by decide +kernel
private theorem w0060_0009_piece79 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 79=true := by decide +kernel
private theorem w0060_0009 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0060_0009_piece72 w0060_0009_piece73) (join_windows (step := 12) (j := 37) w0060_0009_piece74 w0060_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0060_0009_piece76 w0060_0009_piece77) (join_windows (step := 12) (j := 39) w0060_0009_piece78 w0060_0009_piece79)))

private theorem w0060_0010_piece80 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 80=true := by decide +kernel
private theorem w0060_0010_piece81 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 81=true := by decide +kernel
private theorem w0060_0010_piece82 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 82=true := by decide +kernel
private theorem w0060_0010_piece83 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 83=true := by decide +kernel
private theorem w0060_0010_piece84 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 84=true := by decide +kernel
private theorem w0060_0010_piece85 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 85=true := by decide +kernel
private theorem w0060_0010_piece86 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 86=true := by decide +kernel
private theorem w0060_0010_piece87 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 87=true := by decide +kernel
private theorem w0060_0010 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0060_0010_piece80 w0060_0010_piece81) (join_windows (step := 12) (j := 41) w0060_0010_piece82 w0060_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0060_0010_piece84 w0060_0010_piece85) (join_windows (step := 12) (j := 43) w0060_0010_piece86 w0060_0010_piece87)))

private theorem w0060_0011_piece88 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 88=true := by decide +kernel
private theorem w0060_0011_piece89 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 89=true := by decide +kernel
private theorem w0060_0011_piece90 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 90=true := by decide +kernel
private theorem w0060_0011_piece91 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 91=true := by decide +kernel
private theorem w0060_0011_piece92 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 92=true := by decide +kernel
private theorem w0060_0011_piece93 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 93=true := by decide +kernel
private theorem w0060_0011_piece94 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 94=true := by decide +kernel
private theorem w0060_0011_piece95 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 95=true := by decide +kernel
private theorem w0060_0011 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0060_0011_piece88 w0060_0011_piece89) (join_windows (step := 12) (j := 45) w0060_0011_piece90 w0060_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0060_0011_piece92 w0060_0011_piece93) (join_windows (step := 12) (j := 47) w0060_0011_piece94 w0060_0011_piece95)))

private theorem w0060_0012_piece96 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 96=true := by decide +kernel
private theorem w0060_0012_piece97 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 97=true := by decide +kernel
private theorem w0060_0012_piece98 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 98=true := by decide +kernel
private theorem w0060_0012_piece99 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 99=true := by decide +kernel
private theorem w0060_0012_piece100 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 100=true := by decide +kernel
private theorem w0060_0012_piece101 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 101=true := by decide +kernel
private theorem w0060_0012_piece102 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 102=true := by decide +kernel
private theorem w0060_0012_piece103 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 103=true := by decide +kernel
private theorem w0060_0012 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0060_0012_piece96 w0060_0012_piece97) (join_windows (step := 12) (j := 49) w0060_0012_piece98 w0060_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0060_0012_piece100 w0060_0012_piece101) (join_windows (step := 12) (j := 51) w0060_0012_piece102 w0060_0012_piece103)))

private theorem w0060_0013_piece104 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 104=true := by decide +kernel
private theorem w0060_0013_piece105 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 105=true := by decide +kernel
private theorem w0060_0013_piece106 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 106=true := by decide +kernel
private theorem w0060_0013_piece107 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 107=true := by decide +kernel
private theorem w0060_0013_piece108 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 108=true := by decide +kernel
private theorem w0060_0013_piece109 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 109=true := by decide +kernel
private theorem w0060_0013_piece110 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 110=true := by decide +kernel
private theorem w0060_0013_piece111 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 12 111=true := by decide +kernel
private theorem w0060_0013 : Machine.window 12 0 Numbers.base0060 PriceData.ledger0060 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0060_0013_piece104 w0060_0013_piece105) (join_windows (step := 12) (j := 53) w0060_0013_piece106 w0060_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0060_0013_piece108 w0060_0013_piece109) (join_windows (step := 12) (j := 55) w0060_0013_piece110 w0060_0013_piece111)))

theorem batch0060_0000 : Machine.batch 12 0 Numbers.base0060 PriceData.ledger0060 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0060_0000) w0060_0001) w0060_0002) w0060_0003) w0060_0004) w0060_0005) w0060_0006) w0060_0007) w0060_0008) w0060_0009) w0060_0010) w0060_0011) w0060_0012) w0060_0013)

private theorem w0056_0000_piece0 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 0=true := by decide +kernel
private theorem w0056_0000_piece1 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 1=true := by decide +kernel
private theorem w0056_0000_piece2 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 2=true := by decide +kernel
private theorem w0056_0000_piece3 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 3=true := by decide +kernel
private theorem w0056_0000_piece4 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 4=true := by decide +kernel
private theorem w0056_0000_piece5 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 5=true := by decide +kernel
private theorem w0056_0000_piece6 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 6=true := by decide +kernel
private theorem w0056_0000_piece7 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 7=true := by decide +kernel
private theorem w0056_0000 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0056_0000_piece0 w0056_0000_piece1) (join_windows (step := 12) (j := 1) w0056_0000_piece2 w0056_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0056_0000_piece4 w0056_0000_piece5) (join_windows (step := 12) (j := 3) w0056_0000_piece6 w0056_0000_piece7)))

private theorem w0056_0001_piece8 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 8=true := by decide +kernel
private theorem w0056_0001_piece9 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 9=true := by decide +kernel
private theorem w0056_0001_piece10 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 10=true := by decide +kernel
private theorem w0056_0001_piece11 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 11=true := by decide +kernel
private theorem w0056_0001_piece12 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 12=true := by decide +kernel
private theorem w0056_0001_piece13 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 13=true := by decide +kernel
private theorem w0056_0001_piece14 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 14=true := by decide +kernel
private theorem w0056_0001_piece15 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 15=true := by decide +kernel
private theorem w0056_0001 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0056_0001_piece8 w0056_0001_piece9) (join_windows (step := 12) (j := 5) w0056_0001_piece10 w0056_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0056_0001_piece12 w0056_0001_piece13) (join_windows (step := 12) (j := 7) w0056_0001_piece14 w0056_0001_piece15)))

private theorem w0056_0002_piece16 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 16=true := by decide +kernel
private theorem w0056_0002_piece17 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 17=true := by decide +kernel
private theorem w0056_0002_piece18 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 18=true := by decide +kernel
private theorem w0056_0002_piece19 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 19=true := by decide +kernel
private theorem w0056_0002_piece20 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 20=true := by decide +kernel
private theorem w0056_0002_piece21 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 21=true := by decide +kernel
private theorem w0056_0002_piece22 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 22=true := by decide +kernel
private theorem w0056_0002_piece23 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 23=true := by decide +kernel
private theorem w0056_0002 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0056_0002_piece16 w0056_0002_piece17) (join_windows (step := 12) (j := 9) w0056_0002_piece18 w0056_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0056_0002_piece20 w0056_0002_piece21) (join_windows (step := 12) (j := 11) w0056_0002_piece22 w0056_0002_piece23)))

private theorem w0056_0003_piece24 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 24=true := by decide +kernel
private theorem w0056_0003_piece25 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 25=true := by decide +kernel
private theorem w0056_0003_piece26 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 26=true := by decide +kernel
private theorem w0056_0003_piece27 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 27=true := by decide +kernel
private theorem w0056_0003_piece28 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 28=true := by decide +kernel
private theorem w0056_0003_piece29 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 29=true := by decide +kernel
private theorem w0056_0003_piece30 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 30=true := by decide +kernel
private theorem w0056_0003_piece31 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 31=true := by decide +kernel
private theorem w0056_0003 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0056_0003_piece24 w0056_0003_piece25) (join_windows (step := 12) (j := 13) w0056_0003_piece26 w0056_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0056_0003_piece28 w0056_0003_piece29) (join_windows (step := 12) (j := 15) w0056_0003_piece30 w0056_0003_piece31)))

private theorem w0056_0004_piece32 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 32=true := by decide +kernel
private theorem w0056_0004_piece33 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 33=true := by decide +kernel
private theorem w0056_0004_piece34 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 34=true := by decide +kernel
private theorem w0056_0004_piece35 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 35=true := by decide +kernel
private theorem w0056_0004_piece36 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 36=true := by decide +kernel
private theorem w0056_0004_piece37 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 37=true := by decide +kernel
private theorem w0056_0004_piece38 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 38=true := by decide +kernel
private theorem w0056_0004_piece39 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 39=true := by decide +kernel
private theorem w0056_0004 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0056_0004_piece32 w0056_0004_piece33) (join_windows (step := 12) (j := 17) w0056_0004_piece34 w0056_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0056_0004_piece36 w0056_0004_piece37) (join_windows (step := 12) (j := 19) w0056_0004_piece38 w0056_0004_piece39)))

private theorem w0056_0005_piece40 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 40=true := by decide +kernel
private theorem w0056_0005_piece41 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 41=true := by decide +kernel
private theorem w0056_0005_piece42 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 42=true := by decide +kernel
private theorem w0056_0005_piece43 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 43=true := by decide +kernel
private theorem w0056_0005_piece44 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 44=true := by decide +kernel
private theorem w0056_0005_piece45 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 45=true := by decide +kernel
private theorem w0056_0005_piece46 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 46=true := by decide +kernel
private theorem w0056_0005_piece47 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 47=true := by decide +kernel
private theorem w0056_0005 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0056_0005_piece40 w0056_0005_piece41) (join_windows (step := 12) (j := 21) w0056_0005_piece42 w0056_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0056_0005_piece44 w0056_0005_piece45) (join_windows (step := 12) (j := 23) w0056_0005_piece46 w0056_0005_piece47)))

private theorem w0056_0006_piece48 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 48=true := by decide +kernel
private theorem w0056_0006_piece49 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 49=true := by decide +kernel
private theorem w0056_0006_piece50 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 50=true := by decide +kernel
private theorem w0056_0006_piece51 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 51=true := by decide +kernel
private theorem w0056_0006_piece52 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 52=true := by decide +kernel
private theorem w0056_0006_piece53 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 53=true := by decide +kernel
private theorem w0056_0006_piece54 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 54=true := by decide +kernel
private theorem w0056_0006_piece55 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 55=true := by decide +kernel
private theorem w0056_0006 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0056_0006_piece48 w0056_0006_piece49) (join_windows (step := 12) (j := 25) w0056_0006_piece50 w0056_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0056_0006_piece52 w0056_0006_piece53) (join_windows (step := 12) (j := 27) w0056_0006_piece54 w0056_0006_piece55)))

private theorem w0056_0007_piece56 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 56=true := by decide +kernel
private theorem w0056_0007_piece57 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 57=true := by decide +kernel
private theorem w0056_0007_piece58 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 58=true := by decide +kernel
private theorem w0056_0007_piece59 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 59=true := by decide +kernel
private theorem w0056_0007_piece60 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 60=true := by decide +kernel
private theorem w0056_0007_piece61 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 61=true := by decide +kernel
private theorem w0056_0007_piece62 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 62=true := by decide +kernel
private theorem w0056_0007_piece63 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 63=true := by decide +kernel
private theorem w0056_0007 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0056_0007_piece56 w0056_0007_piece57) (join_windows (step := 12) (j := 29) w0056_0007_piece58 w0056_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0056_0007_piece60 w0056_0007_piece61) (join_windows (step := 12) (j := 31) w0056_0007_piece62 w0056_0007_piece63)))

private theorem w0056_0008_piece64 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 64=true := by decide +kernel
private theorem w0056_0008_piece65 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 65=true := by decide +kernel
private theorem w0056_0008_piece66 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 66=true := by decide +kernel
private theorem w0056_0008_piece67 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 67=true := by decide +kernel
private theorem w0056_0008_piece68 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 68=true := by decide +kernel
private theorem w0056_0008_piece69 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 69=true := by decide +kernel
private theorem w0056_0008_piece70 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 70=true := by decide +kernel
private theorem w0056_0008_piece71 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 71=true := by decide +kernel
private theorem w0056_0008 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0056_0008_piece64 w0056_0008_piece65) (join_windows (step := 12) (j := 33) w0056_0008_piece66 w0056_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0056_0008_piece68 w0056_0008_piece69) (join_windows (step := 12) (j := 35) w0056_0008_piece70 w0056_0008_piece71)))

private theorem w0056_0009_piece72 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 72=true := by decide +kernel
private theorem w0056_0009_piece73 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 73=true := by decide +kernel
private theorem w0056_0009_piece74 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 74=true := by decide +kernel
private theorem w0056_0009_piece75 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 75=true := by decide +kernel
private theorem w0056_0009_piece76 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 76=true := by decide +kernel
private theorem w0056_0009_piece77 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 77=true := by decide +kernel
private theorem w0056_0009_piece78 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 78=true := by decide +kernel
private theorem w0056_0009_piece79 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 79=true := by decide +kernel
private theorem w0056_0009 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0056_0009_piece72 w0056_0009_piece73) (join_windows (step := 12) (j := 37) w0056_0009_piece74 w0056_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0056_0009_piece76 w0056_0009_piece77) (join_windows (step := 12) (j := 39) w0056_0009_piece78 w0056_0009_piece79)))

private theorem w0056_0010_piece80 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 80=true := by decide +kernel
private theorem w0056_0010_piece81 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 81=true := by decide +kernel
private theorem w0056_0010_piece82 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 82=true := by decide +kernel
private theorem w0056_0010_piece83 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 83=true := by decide +kernel
private theorem w0056_0010_piece84 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 84=true := by decide +kernel
private theorem w0056_0010_piece85 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 85=true := by decide +kernel
private theorem w0056_0010_piece86 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 86=true := by decide +kernel
private theorem w0056_0010_piece87 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 87=true := by decide +kernel
private theorem w0056_0010 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0056_0010_piece80 w0056_0010_piece81) (join_windows (step := 12) (j := 41) w0056_0010_piece82 w0056_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0056_0010_piece84 w0056_0010_piece85) (join_windows (step := 12) (j := 43) w0056_0010_piece86 w0056_0010_piece87)))

private theorem w0056_0011_piece88 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 88=true := by decide +kernel
private theorem w0056_0011_piece89 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 89=true := by decide +kernel
private theorem w0056_0011_piece90 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 90=true := by decide +kernel
private theorem w0056_0011_piece91 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 91=true := by decide +kernel
private theorem w0056_0011_piece92 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 92=true := by decide +kernel
private theorem w0056_0011_piece93 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 93=true := by decide +kernel
private theorem w0056_0011_piece94 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 94=true := by decide +kernel
private theorem w0056_0011_piece95 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 95=true := by decide +kernel
private theorem w0056_0011 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0056_0011_piece88 w0056_0011_piece89) (join_windows (step := 12) (j := 45) w0056_0011_piece90 w0056_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0056_0011_piece92 w0056_0011_piece93) (join_windows (step := 12) (j := 47) w0056_0011_piece94 w0056_0011_piece95)))

private theorem w0056_0012_piece96 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 96=true := by decide +kernel
private theorem w0056_0012_piece97 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 97=true := by decide +kernel
private theorem w0056_0012_piece98 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 98=true := by decide +kernel
private theorem w0056_0012_piece99 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 99=true := by decide +kernel
private theorem w0056_0012_piece100 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 100=true := by decide +kernel
private theorem w0056_0012_piece101 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 101=true := by decide +kernel
private theorem w0056_0012_piece102 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 102=true := by decide +kernel
private theorem w0056_0012_piece103 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 103=true := by decide +kernel
private theorem w0056_0012 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0056_0012_piece96 w0056_0012_piece97) (join_windows (step := 12) (j := 49) w0056_0012_piece98 w0056_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0056_0012_piece100 w0056_0012_piece101) (join_windows (step := 12) (j := 51) w0056_0012_piece102 w0056_0012_piece103)))

private theorem w0056_0013_piece104 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 104=true := by decide +kernel
private theorem w0056_0013_piece105 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 105=true := by decide +kernel
private theorem w0056_0013_piece106 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 106=true := by decide +kernel
private theorem w0056_0013_piece107 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 107=true := by decide +kernel
private theorem w0056_0013_piece108 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 108=true := by decide +kernel
private theorem w0056_0013_piece109 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 109=true := by decide +kernel
private theorem w0056_0013_piece110 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 110=true := by decide +kernel
private theorem w0056_0013_piece111 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 12 111=true := by decide +kernel
private theorem w0056_0013 : Machine.window 12 0 Numbers.base0056 PriceData.ledger0056 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0056_0013_piece104 w0056_0013_piece105) (join_windows (step := 12) (j := 53) w0056_0013_piece106 w0056_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0056_0013_piece108 w0056_0013_piece109) (join_windows (step := 12) (j := 55) w0056_0013_piece110 w0056_0013_piece111)))

theorem batch0056_0000 : Machine.batch 12 0 Numbers.base0056 PriceData.ledger0056 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0056_0000) w0056_0001) w0056_0002) w0056_0003) w0056_0004) w0056_0005) w0056_0006) w0056_0007) w0056_0008) w0056_0009) w0056_0010) w0056_0011) w0056_0012) w0056_0013)

private theorem w0061_0000_piece0 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 0=true := by decide +kernel
private theorem w0061_0000_piece1 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 1=true := by decide +kernel
private theorem w0061_0000_piece2 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 2=true := by decide +kernel
private theorem w0061_0000_piece3 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 3=true := by decide +kernel
private theorem w0061_0000_piece4 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 4=true := by decide +kernel
private theorem w0061_0000_piece5 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 5=true := by decide +kernel
private theorem w0061_0000_piece6 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 6=true := by decide +kernel
private theorem w0061_0000_piece7 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 7=true := by decide +kernel
private theorem w0061_0000_piece8 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 8=true := by decide +kernel
private theorem w0061_0000_piece9 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 9=true := by decide +kernel
private theorem w0061_0000_piece10 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 10=true := by decide +kernel
private theorem w0061_0000_piece11 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 11=true := by decide +kernel
private theorem w0061_0000_piece12 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 12=true := by decide +kernel
private theorem w0061_0000_piece13 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 13=true := by decide +kernel
private theorem w0061_0000_piece14 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 14=true := by decide +kernel
private theorem w0061_0000_piece15 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 15=true := by decide +kernel
private theorem w0061_0000 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) (join_windows (step := 6) (j := 0) w0061_0000_piece0 w0061_0000_piece1) (join_windows (step := 6) (j := 1) w0061_0000_piece2 w0061_0000_piece3)) (join_windows (step := 12) (j := 1) (join_windows (step := 6) (j := 2) w0061_0000_piece4 w0061_0000_piece5) (join_windows (step := 6) (j := 3) w0061_0000_piece6 w0061_0000_piece7))) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) (join_windows (step := 6) (j := 4) w0061_0000_piece8 w0061_0000_piece9) (join_windows (step := 6) (j := 5) w0061_0000_piece10 w0061_0000_piece11)) (join_windows (step := 12) (j := 3) (join_windows (step := 6) (j := 6) w0061_0000_piece12 w0061_0000_piece13) (join_windows (step := 6) (j := 7) w0061_0000_piece14 w0061_0000_piece15))))

private theorem w0061_0001_piece16 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 16=true := by decide +kernel
private theorem w0061_0001_piece17 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 17=true := by decide +kernel
private theorem w0061_0001_piece18 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 18=true := by decide +kernel
private theorem w0061_0001_piece19 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 19=true := by decide +kernel
private theorem w0061_0001_piece20 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 20=true := by decide +kernel
private theorem w0061_0001_piece21 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 21=true := by decide +kernel
private theorem w0061_0001_piece22 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 22=true := by decide +kernel
private theorem w0061_0001_piece23 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 23=true := by decide +kernel
private theorem w0061_0001_piece24 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 24=true := by decide +kernel
private theorem w0061_0001_piece25 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 25=true := by decide +kernel
private theorem w0061_0001_piece26 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 26=true := by decide +kernel
private theorem w0061_0001_piece27 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 27=true := by decide +kernel
private theorem w0061_0001_piece28 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 28=true := by decide +kernel
private theorem w0061_0001_piece29 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 29=true := by decide +kernel
private theorem w0061_0001_piece30 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 30=true := by decide +kernel
private theorem w0061_0001_piece31 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 31=true := by decide +kernel
private theorem w0061_0001 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) (join_windows (step := 6) (j := 8) w0061_0001_piece16 w0061_0001_piece17) (join_windows (step := 6) (j := 9) w0061_0001_piece18 w0061_0001_piece19)) (join_windows (step := 12) (j := 5) (join_windows (step := 6) (j := 10) w0061_0001_piece20 w0061_0001_piece21) (join_windows (step := 6) (j := 11) w0061_0001_piece22 w0061_0001_piece23))) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) (join_windows (step := 6) (j := 12) w0061_0001_piece24 w0061_0001_piece25) (join_windows (step := 6) (j := 13) w0061_0001_piece26 w0061_0001_piece27)) (join_windows (step := 12) (j := 7) (join_windows (step := 6) (j := 14) w0061_0001_piece28 w0061_0001_piece29) (join_windows (step := 6) (j := 15) w0061_0001_piece30 w0061_0001_piece31))))

private theorem w0061_0002_piece32 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 32=true := by decide +kernel
private theorem w0061_0002_piece33 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 33=true := by decide +kernel
private theorem w0061_0002_piece34 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 34=true := by decide +kernel
private theorem w0061_0002_piece35 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 35=true := by decide +kernel
private theorem w0061_0002_piece36 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 36=true := by decide +kernel
private theorem w0061_0002_piece37 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 37=true := by decide +kernel
private theorem w0061_0002_piece38 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 38=true := by decide +kernel
private theorem w0061_0002_piece39 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 39=true := by decide +kernel
private theorem w0061_0002_piece40 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 40=true := by decide +kernel
private theorem w0061_0002_piece41 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 41=true := by decide +kernel
private theorem w0061_0002_piece42 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 42=true := by decide +kernel
private theorem w0061_0002_piece43 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 43=true := by decide +kernel
private theorem w0061_0002_piece44 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 44=true := by decide +kernel
private theorem w0061_0002_piece45 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 45=true := by decide +kernel
private theorem w0061_0002_piece46 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 46=true := by decide +kernel
private theorem w0061_0002_piece47 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 47=true := by decide +kernel
private theorem w0061_0002 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) (join_windows (step := 6) (j := 16) w0061_0002_piece32 w0061_0002_piece33) (join_windows (step := 6) (j := 17) w0061_0002_piece34 w0061_0002_piece35)) (join_windows (step := 12) (j := 9) (join_windows (step := 6) (j := 18) w0061_0002_piece36 w0061_0002_piece37) (join_windows (step := 6) (j := 19) w0061_0002_piece38 w0061_0002_piece39))) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) (join_windows (step := 6) (j := 20) w0061_0002_piece40 w0061_0002_piece41) (join_windows (step := 6) (j := 21) w0061_0002_piece42 w0061_0002_piece43)) (join_windows (step := 12) (j := 11) (join_windows (step := 6) (j := 22) w0061_0002_piece44 w0061_0002_piece45) (join_windows (step := 6) (j := 23) w0061_0002_piece46 w0061_0002_piece47))))

private theorem w0061_0003_piece48 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 48=true := by decide +kernel
private theorem w0061_0003_piece49 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 49=true := by decide +kernel
private theorem w0061_0003_piece50 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 50=true := by decide +kernel
private theorem w0061_0003_piece51 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 51=true := by decide +kernel
private theorem w0061_0003_piece52 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 52=true := by decide +kernel
private theorem w0061_0003_piece53 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 53=true := by decide +kernel
private theorem w0061_0003_piece54 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 54=true := by decide +kernel
private theorem w0061_0003_piece55 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 55=true := by decide +kernel
private theorem w0061_0003_piece56 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 56=true := by decide +kernel
private theorem w0061_0003_piece57 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 57=true := by decide +kernel
private theorem w0061_0003_piece58 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 58=true := by decide +kernel
private theorem w0061_0003_piece59 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 59=true := by decide +kernel
private theorem w0061_0003_piece60 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 60=true := by decide +kernel
private theorem w0061_0003_piece61 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 61=true := by decide +kernel
private theorem w0061_0003_piece62 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 62=true := by decide +kernel
private theorem w0061_0003_piece63 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 63=true := by decide +kernel
private theorem w0061_0003 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) (join_windows (step := 6) (j := 24) w0061_0003_piece48 w0061_0003_piece49) (join_windows (step := 6) (j := 25) w0061_0003_piece50 w0061_0003_piece51)) (join_windows (step := 12) (j := 13) (join_windows (step := 6) (j := 26) w0061_0003_piece52 w0061_0003_piece53) (join_windows (step := 6) (j := 27) w0061_0003_piece54 w0061_0003_piece55))) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) (join_windows (step := 6) (j := 28) w0061_0003_piece56 w0061_0003_piece57) (join_windows (step := 6) (j := 29) w0061_0003_piece58 w0061_0003_piece59)) (join_windows (step := 12) (j := 15) (join_windows (step := 6) (j := 30) w0061_0003_piece60 w0061_0003_piece61) (join_windows (step := 6) (j := 31) w0061_0003_piece62 w0061_0003_piece63))))

private theorem w0061_0004_piece64 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 64=true := by decide +kernel
private theorem w0061_0004_piece65 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 65=true := by decide +kernel
private theorem w0061_0004_piece66 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 66=true := by decide +kernel
private theorem w0061_0004_piece67 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 67=true := by decide +kernel
private theorem w0061_0004_piece68 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 68=true := by decide +kernel
private theorem w0061_0004_piece69 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 69=true := by decide +kernel
private theorem w0061_0004_piece70 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 70=true := by decide +kernel
private theorem w0061_0004_piece71 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 71=true := by decide +kernel
private theorem w0061_0004_piece72 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 72=true := by decide +kernel
private theorem w0061_0004_piece73 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 73=true := by decide +kernel
private theorem w0061_0004_piece74 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 74=true := by decide +kernel
private theorem w0061_0004_piece75 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 75=true := by decide +kernel
private theorem w0061_0004_piece76 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 76=true := by decide +kernel
private theorem w0061_0004_piece77 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 77=true := by decide +kernel
private theorem w0061_0004_piece78 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 78=true := by decide +kernel
private theorem w0061_0004_piece79 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 79=true := by decide +kernel
private theorem w0061_0004 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) (join_windows (step := 6) (j := 32) w0061_0004_piece64 w0061_0004_piece65) (join_windows (step := 6) (j := 33) w0061_0004_piece66 w0061_0004_piece67)) (join_windows (step := 12) (j := 17) (join_windows (step := 6) (j := 34) w0061_0004_piece68 w0061_0004_piece69) (join_windows (step := 6) (j := 35) w0061_0004_piece70 w0061_0004_piece71))) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) (join_windows (step := 6) (j := 36) w0061_0004_piece72 w0061_0004_piece73) (join_windows (step := 6) (j := 37) w0061_0004_piece74 w0061_0004_piece75)) (join_windows (step := 12) (j := 19) (join_windows (step := 6) (j := 38) w0061_0004_piece76 w0061_0004_piece77) (join_windows (step := 6) (j := 39) w0061_0004_piece78 w0061_0004_piece79))))

private theorem w0061_0005_piece80 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 80=true := by decide +kernel
private theorem w0061_0005_piece81 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 81=true := by decide +kernel
private theorem w0061_0005_piece82 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 82=true := by decide +kernel
private theorem w0061_0005_piece83 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 83=true := by decide +kernel
private theorem w0061_0005_piece84 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 84=true := by decide +kernel
private theorem w0061_0005_piece85 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 85=true := by decide +kernel
private theorem w0061_0005_piece86 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 86=true := by decide +kernel
private theorem w0061_0005_piece87 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 87=true := by decide +kernel
private theorem w0061_0005_piece88 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 88=true := by decide +kernel
private theorem w0061_0005_piece89 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 89=true := by decide +kernel
private theorem w0061_0005_piece90 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 90=true := by decide +kernel
private theorem w0061_0005_piece91 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 91=true := by decide +kernel
private theorem w0061_0005_piece92 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 92=true := by decide +kernel
private theorem w0061_0005_piece93 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 93=true := by decide +kernel
private theorem w0061_0005_piece94 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 94=true := by decide +kernel
private theorem w0061_0005_piece95 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 95=true := by decide +kernel
private theorem w0061_0005 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) (join_windows (step := 6) (j := 40) w0061_0005_piece80 w0061_0005_piece81) (join_windows (step := 6) (j := 41) w0061_0005_piece82 w0061_0005_piece83)) (join_windows (step := 12) (j := 21) (join_windows (step := 6) (j := 42) w0061_0005_piece84 w0061_0005_piece85) (join_windows (step := 6) (j := 43) w0061_0005_piece86 w0061_0005_piece87))) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) (join_windows (step := 6) (j := 44) w0061_0005_piece88 w0061_0005_piece89) (join_windows (step := 6) (j := 45) w0061_0005_piece90 w0061_0005_piece91)) (join_windows (step := 12) (j := 23) (join_windows (step := 6) (j := 46) w0061_0005_piece92 w0061_0005_piece93) (join_windows (step := 6) (j := 47) w0061_0005_piece94 w0061_0005_piece95))))

private theorem w0061_0006_piece96 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 96=true := by decide +kernel
private theorem w0061_0006_piece97 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 97=true := by decide +kernel
private theorem w0061_0006_piece98 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 98=true := by decide +kernel
private theorem w0061_0006_piece99 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 99=true := by decide +kernel
private theorem w0061_0006_piece100 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 100=true := by decide +kernel
private theorem w0061_0006_piece101 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 101=true := by decide +kernel
private theorem w0061_0006_piece102 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 102=true := by decide +kernel
private theorem w0061_0006_piece103 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 103=true := by decide +kernel
private theorem w0061_0006_piece104 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 104=true := by decide +kernel
private theorem w0061_0006_piece105 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 105=true := by decide +kernel
private theorem w0061_0006_piece106 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 106=true := by decide +kernel
private theorem w0061_0006_piece107 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 107=true := by decide +kernel
private theorem w0061_0006_piece108 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 108=true := by decide +kernel
private theorem w0061_0006_piece109 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 109=true := by decide +kernel
private theorem w0061_0006_piece110 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 110=true := by decide +kernel
private theorem w0061_0006_piece111 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 111=true := by decide +kernel
private theorem w0061_0006 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) (join_windows (step := 6) (j := 48) w0061_0006_piece96 w0061_0006_piece97) (join_windows (step := 6) (j := 49) w0061_0006_piece98 w0061_0006_piece99)) (join_windows (step := 12) (j := 25) (join_windows (step := 6) (j := 50) w0061_0006_piece100 w0061_0006_piece101) (join_windows (step := 6) (j := 51) w0061_0006_piece102 w0061_0006_piece103))) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) (join_windows (step := 6) (j := 52) w0061_0006_piece104 w0061_0006_piece105) (join_windows (step := 6) (j := 53) w0061_0006_piece106 w0061_0006_piece107)) (join_windows (step := 12) (j := 27) (join_windows (step := 6) (j := 54) w0061_0006_piece108 w0061_0006_piece109) (join_windows (step := 6) (j := 55) w0061_0006_piece110 w0061_0006_piece111))))

private theorem w0061_0007_piece112 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 112=true := by decide +kernel
private theorem w0061_0007_piece113 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 113=true := by decide +kernel
private theorem w0061_0007_piece114 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 114=true := by decide +kernel
private theorem w0061_0007_piece115 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 115=true := by decide +kernel
private theorem w0061_0007_piece116 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 116=true := by decide +kernel
private theorem w0061_0007_piece117 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 117=true := by decide +kernel
private theorem w0061_0007_piece118 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 118=true := by decide +kernel
private theorem w0061_0007_piece119 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 119=true := by decide +kernel
private theorem w0061_0007_piece120 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 120=true := by decide +kernel
private theorem w0061_0007_piece121 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 121=true := by decide +kernel
private theorem w0061_0007_piece122 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 122=true := by decide +kernel
private theorem w0061_0007_piece123 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 123=true := by decide +kernel
private theorem w0061_0007_piece124 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 124=true := by decide +kernel
private theorem w0061_0007_piece125 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 125=true := by decide +kernel
private theorem w0061_0007_piece126 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 126=true := by decide +kernel
private theorem w0061_0007_piece127 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 127=true := by decide +kernel
private theorem w0061_0007 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) (join_windows (step := 6) (j := 56) w0061_0007_piece112 w0061_0007_piece113) (join_windows (step := 6) (j := 57) w0061_0007_piece114 w0061_0007_piece115)) (join_windows (step := 12) (j := 29) (join_windows (step := 6) (j := 58) w0061_0007_piece116 w0061_0007_piece117) (join_windows (step := 6) (j := 59) w0061_0007_piece118 w0061_0007_piece119))) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) (join_windows (step := 6) (j := 60) w0061_0007_piece120 w0061_0007_piece121) (join_windows (step := 6) (j := 61) w0061_0007_piece122 w0061_0007_piece123)) (join_windows (step := 12) (j := 31) (join_windows (step := 6) (j := 62) w0061_0007_piece124 w0061_0007_piece125) (join_windows (step := 6) (j := 63) w0061_0007_piece126 w0061_0007_piece127))))

private theorem w0061_0008_piece128 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 128=true := by decide +kernel
private theorem w0061_0008_piece129 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 129=true := by decide +kernel
private theorem w0061_0008_piece130 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 130=true := by decide +kernel
private theorem w0061_0008_piece131 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 131=true := by decide +kernel
private theorem w0061_0008_piece132 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 132=true := by decide +kernel
private theorem w0061_0008_piece133 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 133=true := by decide +kernel
private theorem w0061_0008_piece134 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 134=true := by decide +kernel
private theorem w0061_0008_piece135 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 135=true := by decide +kernel
private theorem w0061_0008_piece136 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 136=true := by decide +kernel
private theorem w0061_0008_piece137 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 137=true := by decide +kernel
private theorem w0061_0008_piece138 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 138=true := by decide +kernel
private theorem w0061_0008_piece139 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 139=true := by decide +kernel
private theorem w0061_0008_piece140 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 140=true := by decide +kernel
private theorem w0061_0008_piece141 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 141=true := by decide +kernel
private theorem w0061_0008_piece142 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 142=true := by decide +kernel
private theorem w0061_0008_piece143 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 143=true := by decide +kernel
private theorem w0061_0008 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) (join_windows (step := 6) (j := 64) w0061_0008_piece128 w0061_0008_piece129) (join_windows (step := 6) (j := 65) w0061_0008_piece130 w0061_0008_piece131)) (join_windows (step := 12) (j := 33) (join_windows (step := 6) (j := 66) w0061_0008_piece132 w0061_0008_piece133) (join_windows (step := 6) (j := 67) w0061_0008_piece134 w0061_0008_piece135))) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) (join_windows (step := 6) (j := 68) w0061_0008_piece136 w0061_0008_piece137) (join_windows (step := 6) (j := 69) w0061_0008_piece138 w0061_0008_piece139)) (join_windows (step := 12) (j := 35) (join_windows (step := 6) (j := 70) w0061_0008_piece140 w0061_0008_piece141) (join_windows (step := 6) (j := 71) w0061_0008_piece142 w0061_0008_piece143))))

private theorem w0061_0009_piece144 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 144=true := by decide +kernel
private theorem w0061_0009_piece145 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 145=true := by decide +kernel
private theorem w0061_0009_piece146 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 146=true := by decide +kernel
private theorem w0061_0009_piece147 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 147=true := by decide +kernel
private theorem w0061_0009_piece148 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 148=true := by decide +kernel
private theorem w0061_0009_piece149 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 149=true := by decide +kernel
private theorem w0061_0009_piece150 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 150=true := by decide +kernel
private theorem w0061_0009_piece151 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 151=true := by decide +kernel
private theorem w0061_0009_piece152 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 152=true := by decide +kernel
private theorem w0061_0009_piece153 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 153=true := by decide +kernel
private theorem w0061_0009_piece154 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 154=true := by decide +kernel
private theorem w0061_0009_piece155 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 155=true := by decide +kernel
private theorem w0061_0009_piece156 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 156=true := by decide +kernel
private theorem w0061_0009_piece157 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 157=true := by decide +kernel
private theorem w0061_0009_piece158 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 158=true := by decide +kernel
private theorem w0061_0009_piece159 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 159=true := by decide +kernel
private theorem w0061_0009 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) (join_windows (step := 6) (j := 72) w0061_0009_piece144 w0061_0009_piece145) (join_windows (step := 6) (j := 73) w0061_0009_piece146 w0061_0009_piece147)) (join_windows (step := 12) (j := 37) (join_windows (step := 6) (j := 74) w0061_0009_piece148 w0061_0009_piece149) (join_windows (step := 6) (j := 75) w0061_0009_piece150 w0061_0009_piece151))) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) (join_windows (step := 6) (j := 76) w0061_0009_piece152 w0061_0009_piece153) (join_windows (step := 6) (j := 77) w0061_0009_piece154 w0061_0009_piece155)) (join_windows (step := 12) (j := 39) (join_windows (step := 6) (j := 78) w0061_0009_piece156 w0061_0009_piece157) (join_windows (step := 6) (j := 79) w0061_0009_piece158 w0061_0009_piece159))))

private theorem w0061_0010_piece160 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 160=true := by decide +kernel
private theorem w0061_0010_piece161 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 161=true := by decide +kernel
private theorem w0061_0010_piece162 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 162=true := by decide +kernel
private theorem w0061_0010_piece163 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 163=true := by decide +kernel
private theorem w0061_0010_piece164 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 164=true := by decide +kernel
private theorem w0061_0010_piece165 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 165=true := by decide +kernel
private theorem w0061_0010_piece166 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 166=true := by decide +kernel
private theorem w0061_0010_piece167 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 167=true := by decide +kernel
private theorem w0061_0010_piece168 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 168=true := by decide +kernel
private theorem w0061_0010_piece169 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 169=true := by decide +kernel
private theorem w0061_0010_piece170 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 170=true := by decide +kernel
private theorem w0061_0010_piece171 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 171=true := by decide +kernel
private theorem w0061_0010_piece172 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 172=true := by decide +kernel
private theorem w0061_0010_piece173 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 173=true := by decide +kernel
private theorem w0061_0010_piece174 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 174=true := by decide +kernel
private theorem w0061_0010_piece175 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 175=true := by decide +kernel
private theorem w0061_0010 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) (join_windows (step := 6) (j := 80) w0061_0010_piece160 w0061_0010_piece161) (join_windows (step := 6) (j := 81) w0061_0010_piece162 w0061_0010_piece163)) (join_windows (step := 12) (j := 41) (join_windows (step := 6) (j := 82) w0061_0010_piece164 w0061_0010_piece165) (join_windows (step := 6) (j := 83) w0061_0010_piece166 w0061_0010_piece167))) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) (join_windows (step := 6) (j := 84) w0061_0010_piece168 w0061_0010_piece169) (join_windows (step := 6) (j := 85) w0061_0010_piece170 w0061_0010_piece171)) (join_windows (step := 12) (j := 43) (join_windows (step := 6) (j := 86) w0061_0010_piece172 w0061_0010_piece173) (join_windows (step := 6) (j := 87) w0061_0010_piece174 w0061_0010_piece175))))

private theorem w0061_0011_piece176 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 176=true := by decide +kernel
private theorem w0061_0011_piece177 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 177=true := by decide +kernel
private theorem w0061_0011_piece178 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 178=true := by decide +kernel
private theorem w0061_0011_piece179 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 179=true := by decide +kernel
private theorem w0061_0011_piece180 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 180=true := by decide +kernel
private theorem w0061_0011_piece181 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 181=true := by decide +kernel
private theorem w0061_0011_piece182 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 182=true := by decide +kernel
private theorem w0061_0011_piece183 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 183=true := by decide +kernel
private theorem w0061_0011_piece184 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 184=true := by decide +kernel
private theorem w0061_0011_piece185 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 185=true := by decide +kernel
private theorem w0061_0011_piece186 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 186=true := by decide +kernel
private theorem w0061_0011_piece187 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 187=true := by decide +kernel
private theorem w0061_0011_piece188 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 188=true := by decide +kernel
private theorem w0061_0011_piece189 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 189=true := by decide +kernel
private theorem w0061_0011_piece190 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 190=true := by decide +kernel
private theorem w0061_0011_piece191 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 191=true := by decide +kernel
private theorem w0061_0011 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) (join_windows (step := 6) (j := 88) w0061_0011_piece176 w0061_0011_piece177) (join_windows (step := 6) (j := 89) w0061_0011_piece178 w0061_0011_piece179)) (join_windows (step := 12) (j := 45) (join_windows (step := 6) (j := 90) w0061_0011_piece180 w0061_0011_piece181) (join_windows (step := 6) (j := 91) w0061_0011_piece182 w0061_0011_piece183))) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) (join_windows (step := 6) (j := 92) w0061_0011_piece184 w0061_0011_piece185) (join_windows (step := 6) (j := 93) w0061_0011_piece186 w0061_0011_piece187)) (join_windows (step := 12) (j := 47) (join_windows (step := 6) (j := 94) w0061_0011_piece188 w0061_0011_piece189) (join_windows (step := 6) (j := 95) w0061_0011_piece190 w0061_0011_piece191))))

private theorem w0061_0012_piece192 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 192=true := by decide +kernel
private theorem w0061_0012_piece193 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 193=true := by decide +kernel
private theorem w0061_0012_piece194 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 194=true := by decide +kernel
private theorem w0061_0012_piece195 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 195=true := by decide +kernel
private theorem w0061_0012_piece196 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 196=true := by decide +kernel
private theorem w0061_0012_piece197 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 197=true := by decide +kernel
private theorem w0061_0012_piece198 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 198=true := by decide +kernel
private theorem w0061_0012_piece199 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 199=true := by decide +kernel
private theorem w0061_0012_piece200 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 200=true := by decide +kernel
private theorem w0061_0012_piece201 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 201=true := by decide +kernel
private theorem w0061_0012_piece202 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 202=true := by decide +kernel
private theorem w0061_0012_piece203 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 203=true := by decide +kernel
private theorem w0061_0012_piece204 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 204=true := by decide +kernel
private theorem w0061_0012_piece205 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 205=true := by decide +kernel
private theorem w0061_0012_piece206 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 206=true := by decide +kernel
private theorem w0061_0012_piece207 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 207=true := by decide +kernel
private theorem w0061_0012 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) (join_windows (step := 6) (j := 96) w0061_0012_piece192 w0061_0012_piece193) (join_windows (step := 6) (j := 97) w0061_0012_piece194 w0061_0012_piece195)) (join_windows (step := 12) (j := 49) (join_windows (step := 6) (j := 98) w0061_0012_piece196 w0061_0012_piece197) (join_windows (step := 6) (j := 99) w0061_0012_piece198 w0061_0012_piece199))) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) (join_windows (step := 6) (j := 100) w0061_0012_piece200 w0061_0012_piece201) (join_windows (step := 6) (j := 101) w0061_0012_piece202 w0061_0012_piece203)) (join_windows (step := 12) (j := 51) (join_windows (step := 6) (j := 102) w0061_0012_piece204 w0061_0012_piece205) (join_windows (step := 6) (j := 103) w0061_0012_piece206 w0061_0012_piece207))))

private theorem w0061_0013_piece208 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 208=true := by decide +kernel
private theorem w0061_0013_piece209 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 209=true := by decide +kernel
private theorem w0061_0013_piece210 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 210=true := by decide +kernel
private theorem w0061_0013_piece211 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 211=true := by decide +kernel
private theorem w0061_0013_piece212 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 212=true := by decide +kernel
private theorem w0061_0013_piece213 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 213=true := by decide +kernel
private theorem w0061_0013_piece214 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 214=true := by decide +kernel
private theorem w0061_0013_piece215 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 215=true := by decide +kernel
private theorem w0061_0013_piece216 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 216=true := by decide +kernel
private theorem w0061_0013_piece217 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 217=true := by decide +kernel
private theorem w0061_0013_piece218 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 218=true := by decide +kernel
private theorem w0061_0013_piece219 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 219=true := by decide +kernel
private theorem w0061_0013_piece220 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 220=true := by decide +kernel
private theorem w0061_0013_piece221 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 221=true := by decide +kernel
private theorem w0061_0013_piece222 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 222=true := by decide +kernel
private theorem w0061_0013_piece223 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 223=true := by decide +kernel
private theorem w0061_0013 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) (join_windows (step := 6) (j := 104) w0061_0013_piece208 w0061_0013_piece209) (join_windows (step := 6) (j := 105) w0061_0013_piece210 w0061_0013_piece211)) (join_windows (step := 12) (j := 53) (join_windows (step := 6) (j := 106) w0061_0013_piece212 w0061_0013_piece213) (join_windows (step := 6) (j := 107) w0061_0013_piece214 w0061_0013_piece215))) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) (join_windows (step := 6) (j := 108) w0061_0013_piece216 w0061_0013_piece217) (join_windows (step := 6) (j := 109) w0061_0013_piece218 w0061_0013_piece219)) (join_windows (step := 12) (j := 55) (join_windows (step := 6) (j := 110) w0061_0013_piece220 w0061_0013_piece221) (join_windows (step := 6) (j := 111) w0061_0013_piece222 w0061_0013_piece223))))

private theorem w0061_0014_piece224 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 224=true := by decide +kernel
private theorem w0061_0014_piece225 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 225=true := by decide +kernel
private theorem w0061_0014_piece226 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 226=true := by decide +kernel
private theorem w0061_0014_piece227 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 227=true := by decide +kernel
private theorem w0061_0014_piece228 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 228=true := by decide +kernel
private theorem w0061_0014_piece229 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 229=true := by decide +kernel
private theorem w0061_0014_piece230 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 230=true := by decide +kernel
private theorem w0061_0014_piece231 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 231=true := by decide +kernel
private theorem w0061_0014_piece232 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 232=true := by decide +kernel
private theorem w0061_0014_piece233 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 233=true := by decide +kernel
private theorem w0061_0014_piece234 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 234=true := by decide +kernel
private theorem w0061_0014_piece235 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 235=true := by decide +kernel
private theorem w0061_0014_piece236 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 236=true := by decide +kernel
private theorem w0061_0014_piece237 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 237=true := by decide +kernel
private theorem w0061_0014_piece238 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 238=true := by decide +kernel
private theorem w0061_0014_piece239 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 239=true := by decide +kernel
private theorem w0061_0014 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) (join_windows (step := 6) (j := 112) w0061_0014_piece224 w0061_0014_piece225) (join_windows (step := 6) (j := 113) w0061_0014_piece226 w0061_0014_piece227)) (join_windows (step := 12) (j := 57) (join_windows (step := 6) (j := 114) w0061_0014_piece228 w0061_0014_piece229) (join_windows (step := 6) (j := 115) w0061_0014_piece230 w0061_0014_piece231))) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) (join_windows (step := 6) (j := 116) w0061_0014_piece232 w0061_0014_piece233) (join_windows (step := 6) (j := 117) w0061_0014_piece234 w0061_0014_piece235)) (join_windows (step := 12) (j := 59) (join_windows (step := 6) (j := 118) w0061_0014_piece236 w0061_0014_piece237) (join_windows (step := 6) (j := 119) w0061_0014_piece238 w0061_0014_piece239))))

private theorem w0061_0015_piece240 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 240=true := by decide +kernel
private theorem w0061_0015_piece241 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 241=true := by decide +kernel
private theorem w0061_0015_piece242 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 242=true := by decide +kernel
private theorem w0061_0015_piece243 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 243=true := by decide +kernel
private theorem w0061_0015_piece244 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 244=true := by decide +kernel
private theorem w0061_0015_piece245 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 245=true := by decide +kernel
private theorem w0061_0015_piece246 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 246=true := by decide +kernel
private theorem w0061_0015_piece247 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 247=true := by decide +kernel
private theorem w0061_0015_piece248 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 248=true := by decide +kernel
private theorem w0061_0015_piece249 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 249=true := by decide +kernel
private theorem w0061_0015_piece250 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 250=true := by decide +kernel
private theorem w0061_0015_piece251 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 251=true := by decide +kernel
private theorem w0061_0015_piece252 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 252=true := by decide +kernel
private theorem w0061_0015_piece253 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 253=true := by decide +kernel
private theorem w0061_0015_piece254 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 254=true := by decide +kernel
private theorem w0061_0015_piece255 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 6 255=true := by decide +kernel
private theorem w0061_0015 : Machine.window 13 0 Numbers.base0061 PriceData.ledger0061 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) (join_windows (step := 12) (j := 60) (join_windows (step := 6) (j := 120) w0061_0015_piece240 w0061_0015_piece241) (join_windows (step := 6) (j := 121) w0061_0015_piece242 w0061_0015_piece243)) (join_windows (step := 12) (j := 61) (join_windows (step := 6) (j := 122) w0061_0015_piece244 w0061_0015_piece245) (join_windows (step := 6) (j := 123) w0061_0015_piece246 w0061_0015_piece247))) (join_windows (step := 24) (j := 31) (join_windows (step := 12) (j := 62) (join_windows (step := 6) (j := 124) w0061_0015_piece248 w0061_0015_piece249) (join_windows (step := 6) (j := 125) w0061_0015_piece250 w0061_0015_piece251)) (join_windows (step := 12) (j := 63) (join_windows (step := 6) (j := 126) w0061_0015_piece252 w0061_0015_piece253) (join_windows (step := 6) (j := 127) w0061_0015_piece254 w0061_0015_piece255))))

theorem batch0061_0000 : Machine.batch 13 0 Numbers.base0061 PriceData.ledger0061 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0061_0000) w0061_0001) w0061_0002) w0061_0003) w0061_0004) w0061_0005) w0061_0006) w0061_0007) w0061_0008) w0061_0009) w0061_0010) w0061_0011) w0061_0012) w0061_0013) w0061_0014) w0061_0015)

private theorem w0054_0000_piece0 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 0=true := by decide +kernel
private theorem w0054_0000_piece1 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 1=true := by decide +kernel
private theorem w0054_0000_piece2 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 2=true := by decide +kernel
private theorem w0054_0000_piece3 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 3=true := by decide +kernel
private theorem w0054_0000 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0054_0000_piece0 w0054_0000_piece1) (join_windows (step := 24) (j := 1) w0054_0000_piece2 w0054_0000_piece3))

private theorem w0054_0001_piece4 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 4=true := by decide +kernel
private theorem w0054_0001_piece5 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 5=true := by decide +kernel
private theorem w0054_0001_piece6 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 6=true := by decide +kernel
private theorem w0054_0001_piece7 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 7=true := by decide +kernel
private theorem w0054_0001 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0054_0001_piece4 w0054_0001_piece5) (join_windows (step := 24) (j := 3) w0054_0001_piece6 w0054_0001_piece7))

private theorem w0054_0002_piece8 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 8=true := by decide +kernel
private theorem w0054_0002_piece9 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 9=true := by decide +kernel
private theorem w0054_0002_piece10 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 10=true := by decide +kernel
private theorem w0054_0002_piece11 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 11=true := by decide +kernel
private theorem w0054_0002 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0054_0002_piece8 w0054_0002_piece9) (join_windows (step := 24) (j := 5) w0054_0002_piece10 w0054_0002_piece11))

private theorem w0054_0003_piece12 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 12=true := by decide +kernel
private theorem w0054_0003_piece13 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 13=true := by decide +kernel
private theorem w0054_0003_piece14 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 14=true := by decide +kernel
private theorem w0054_0003_piece15 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 15=true := by decide +kernel
private theorem w0054_0003 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0054_0003_piece12 w0054_0003_piece13) (join_windows (step := 24) (j := 7) w0054_0003_piece14 w0054_0003_piece15))

private theorem w0054_0004_piece16 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 16=true := by decide +kernel
private theorem w0054_0004_piece17 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 17=true := by decide +kernel
private theorem w0054_0004_piece18 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 18=true := by decide +kernel
private theorem w0054_0004_piece19 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 19=true := by decide +kernel
private theorem w0054_0004 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0054_0004_piece16 w0054_0004_piece17) (join_windows (step := 24) (j := 9) w0054_0004_piece18 w0054_0004_piece19))

private theorem w0054_0005_piece20 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 20=true := by decide +kernel
private theorem w0054_0005_piece21 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 21=true := by decide +kernel
private theorem w0054_0005_piece22 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 22=true := by decide +kernel
private theorem w0054_0005_piece23 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 23=true := by decide +kernel
private theorem w0054_0005 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0054_0005_piece20 w0054_0005_piece21) (join_windows (step := 24) (j := 11) w0054_0005_piece22 w0054_0005_piece23))

private theorem w0054_0006_piece24 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 24=true := by decide +kernel
private theorem w0054_0006_piece25 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 25=true := by decide +kernel
private theorem w0054_0006_piece26 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 26=true := by decide +kernel
private theorem w0054_0006_piece27 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 27=true := by decide +kernel
private theorem w0054_0006 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0054_0006_piece24 w0054_0006_piece25) (join_windows (step := 24) (j := 13) w0054_0006_piece26 w0054_0006_piece27))

private theorem w0054_0007_piece28 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 28=true := by decide +kernel
private theorem w0054_0007_piece29 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 29=true := by decide +kernel
private theorem w0054_0007_piece30 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 30=true := by decide +kernel
private theorem w0054_0007_piece31 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 31=true := by decide +kernel
private theorem w0054_0007 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0054_0007_piece28 w0054_0007_piece29) (join_windows (step := 24) (j := 15) w0054_0007_piece30 w0054_0007_piece31))

private theorem w0054_0008_piece32 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 32=true := by decide +kernel
private theorem w0054_0008_piece33 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 33=true := by decide +kernel
private theorem w0054_0008_piece34 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 34=true := by decide +kernel
private theorem w0054_0008_piece35 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 35=true := by decide +kernel
private theorem w0054_0008 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0054_0008_piece32 w0054_0008_piece33) (join_windows (step := 24) (j := 17) w0054_0008_piece34 w0054_0008_piece35))

private theorem w0054_0009_piece36 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 36=true := by decide +kernel
private theorem w0054_0009_piece37 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 37=true := by decide +kernel
private theorem w0054_0009_piece38 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 38=true := by decide +kernel
private theorem w0054_0009_piece39 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 39=true := by decide +kernel
private theorem w0054_0009 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0054_0009_piece36 w0054_0009_piece37) (join_windows (step := 24) (j := 19) w0054_0009_piece38 w0054_0009_piece39))

private theorem w0054_0010_piece40 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 40=true := by decide +kernel
private theorem w0054_0010_piece41 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 41=true := by decide +kernel
private theorem w0054_0010_piece42 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 42=true := by decide +kernel
private theorem w0054_0010_piece43 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 43=true := by decide +kernel
private theorem w0054_0010 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0054_0010_piece40 w0054_0010_piece41) (join_windows (step := 24) (j := 21) w0054_0010_piece42 w0054_0010_piece43))

private theorem w0054_0011_piece44 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 44=true := by decide +kernel
private theorem w0054_0011_piece45 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 45=true := by decide +kernel
private theorem w0054_0011_piece46 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 46=true := by decide +kernel
private theorem w0054_0011_piece47 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 47=true := by decide +kernel
private theorem w0054_0011 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0054_0011_piece44 w0054_0011_piece45) (join_windows (step := 24) (j := 23) w0054_0011_piece46 w0054_0011_piece47))

private theorem w0054_0012_piece48 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 48=true := by decide +kernel
private theorem w0054_0012_piece49 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 49=true := by decide +kernel
private theorem w0054_0012_piece50 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 50=true := by decide +kernel
private theorem w0054_0012_piece51 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 51=true := by decide +kernel
private theorem w0054_0012 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0054_0012_piece48 w0054_0012_piece49) (join_windows (step := 24) (j := 25) w0054_0012_piece50 w0054_0012_piece51))

private theorem w0054_0013_piece52 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 52=true := by decide +kernel
private theorem w0054_0013_piece53 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 53=true := by decide +kernel
private theorem w0054_0013_piece54 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 54=true := by decide +kernel
private theorem w0054_0013_piece55 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 55=true := by decide +kernel
private theorem w0054_0013 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0054_0013_piece52 w0054_0013_piece53) (join_windows (step := 24) (j := 27) w0054_0013_piece54 w0054_0013_piece55))

private theorem w0054_0014_piece56 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 56=true := by decide +kernel
private theorem w0054_0014_piece57 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 57=true := by decide +kernel
private theorem w0054_0014_piece58 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 58=true := by decide +kernel
private theorem w0054_0014_piece59 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 59=true := by decide +kernel
private theorem w0054_0014 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0054_0014_piece56 w0054_0014_piece57) (join_windows (step := 24) (j := 29) w0054_0014_piece58 w0054_0014_piece59))

private theorem w0054_0015_piece60 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 60=true := by decide +kernel
private theorem w0054_0015_piece61 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 61=true := by decide +kernel
private theorem w0054_0015_piece62 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 62=true := by decide +kernel
private theorem w0054_0015_piece63 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 63=true := by decide +kernel
private theorem w0054_0015 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0054_0015_piece60 w0054_0015_piece61) (join_windows (step := 24) (j := 31) w0054_0015_piece62 w0054_0015_piece63))

private theorem w0054_0016_piece64 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 64=true := by decide +kernel
private theorem w0054_0016_piece65 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 65=true := by decide +kernel
private theorem w0054_0016_piece66 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 66=true := by decide +kernel
private theorem w0054_0016_piece67 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 24 67=true := by decide +kernel
private theorem w0054_0016 : Machine.window 11 0 Numbers.base0054 PriceData.ledger0054 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w0054_0016_piece64 w0054_0016_piece65) (join_windows (step := 24) (j := 33) w0054_0016_piece66 w0054_0016_piece67))

theorem batch0054_0000 : Machine.batch 11 0 Numbers.base0054 PriceData.ledger0054 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0054_0000) w0054_0001) w0054_0002) w0054_0003) w0054_0004) w0054_0005) w0054_0006) w0054_0007) w0054_0008) w0054_0009) w0054_0010) w0054_0011) w0054_0012) w0054_0013) w0054_0014) w0054_0015) w0054_0016)

end Levine.BookPair.IntegerChecks
