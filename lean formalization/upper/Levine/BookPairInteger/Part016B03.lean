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

private theorem w0047_0000_piece0 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 0=true := by decide +kernel
private theorem w0047_0000_piece1 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 1=true := by decide +kernel
private theorem w0047_0000_piece2 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 2=true := by decide +kernel
private theorem w0047_0000_piece3 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 3=true := by decide +kernel
private theorem w0047_0000_piece4 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 4=true := by decide +kernel
private theorem w0047_0000_piece5 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 5=true := by decide +kernel
private theorem w0047_0000_piece6 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 6=true := by decide +kernel
private theorem w0047_0000_piece7 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 7=true := by decide +kernel
private theorem w0047_0000 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0047_0000_piece0 w0047_0000_piece1) (join_windows (step := 12) (j := 1) w0047_0000_piece2 w0047_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0047_0000_piece4 w0047_0000_piece5) (join_windows (step := 12) (j := 3) w0047_0000_piece6 w0047_0000_piece7)))

private theorem w0047_0001_piece8 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 8=true := by decide +kernel
private theorem w0047_0001_piece9 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 9=true := by decide +kernel
private theorem w0047_0001_piece10 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 10=true := by decide +kernel
private theorem w0047_0001_piece11 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 11=true := by decide +kernel
private theorem w0047_0001_piece12 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 12=true := by decide +kernel
private theorem w0047_0001_piece13 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 13=true := by decide +kernel
private theorem w0047_0001_piece14 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 14=true := by decide +kernel
private theorem w0047_0001_piece15 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 15=true := by decide +kernel
private theorem w0047_0001 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0047_0001_piece8 w0047_0001_piece9) (join_windows (step := 12) (j := 5) w0047_0001_piece10 w0047_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0047_0001_piece12 w0047_0001_piece13) (join_windows (step := 12) (j := 7) w0047_0001_piece14 w0047_0001_piece15)))

private theorem w0047_0002_piece16 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 16=true := by decide +kernel
private theorem w0047_0002_piece17 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 17=true := by decide +kernel
private theorem w0047_0002_piece18 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 18=true := by decide +kernel
private theorem w0047_0002_piece19 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 19=true := by decide +kernel
private theorem w0047_0002_piece20 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 20=true := by decide +kernel
private theorem w0047_0002_piece21 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 21=true := by decide +kernel
private theorem w0047_0002_piece22 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 22=true := by decide +kernel
private theorem w0047_0002_piece23 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 23=true := by decide +kernel
private theorem w0047_0002 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0047_0002_piece16 w0047_0002_piece17) (join_windows (step := 12) (j := 9) w0047_0002_piece18 w0047_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0047_0002_piece20 w0047_0002_piece21) (join_windows (step := 12) (j := 11) w0047_0002_piece22 w0047_0002_piece23)))

private theorem w0047_0003_piece24 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 24=true := by decide +kernel
private theorem w0047_0003_piece25 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 25=true := by decide +kernel
private theorem w0047_0003_piece26 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 26=true := by decide +kernel
private theorem w0047_0003_piece27 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 27=true := by decide +kernel
private theorem w0047_0003_piece28 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 28=true := by decide +kernel
private theorem w0047_0003_piece29 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 29=true := by decide +kernel
private theorem w0047_0003_piece30 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 30=true := by decide +kernel
private theorem w0047_0003_piece31 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 31=true := by decide +kernel
private theorem w0047_0003 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0047_0003_piece24 w0047_0003_piece25) (join_windows (step := 12) (j := 13) w0047_0003_piece26 w0047_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0047_0003_piece28 w0047_0003_piece29) (join_windows (step := 12) (j := 15) w0047_0003_piece30 w0047_0003_piece31)))

private theorem w0047_0004_piece32 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 32=true := by decide +kernel
private theorem w0047_0004_piece33 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 33=true := by decide +kernel
private theorem w0047_0004_piece34 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 34=true := by decide +kernel
private theorem w0047_0004_piece35 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 35=true := by decide +kernel
private theorem w0047_0004_piece36 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 36=true := by decide +kernel
private theorem w0047_0004_piece37 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 37=true := by decide +kernel
private theorem w0047_0004_piece38 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 38=true := by decide +kernel
private theorem w0047_0004_piece39 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 39=true := by decide +kernel
private theorem w0047_0004 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0047_0004_piece32 w0047_0004_piece33) (join_windows (step := 12) (j := 17) w0047_0004_piece34 w0047_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0047_0004_piece36 w0047_0004_piece37) (join_windows (step := 12) (j := 19) w0047_0004_piece38 w0047_0004_piece39)))

private theorem w0047_0005_piece40 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 40=true := by decide +kernel
private theorem w0047_0005_piece41 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 41=true := by decide +kernel
private theorem w0047_0005_piece42 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 42=true := by decide +kernel
private theorem w0047_0005_piece43 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 43=true := by decide +kernel
private theorem w0047_0005_piece44 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 44=true := by decide +kernel
private theorem w0047_0005_piece45 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 45=true := by decide +kernel
private theorem w0047_0005_piece46 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 46=true := by decide +kernel
private theorem w0047_0005_piece47 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 47=true := by decide +kernel
private theorem w0047_0005 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0047_0005_piece40 w0047_0005_piece41) (join_windows (step := 12) (j := 21) w0047_0005_piece42 w0047_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0047_0005_piece44 w0047_0005_piece45) (join_windows (step := 12) (j := 23) w0047_0005_piece46 w0047_0005_piece47)))

private theorem w0047_0006_piece48 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 48=true := by decide +kernel
private theorem w0047_0006_piece49 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 49=true := by decide +kernel
private theorem w0047_0006_piece50 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 50=true := by decide +kernel
private theorem w0047_0006_piece51 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 51=true := by decide +kernel
private theorem w0047_0006_piece52 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 52=true := by decide +kernel
private theorem w0047_0006_piece53 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 53=true := by decide +kernel
private theorem w0047_0006_piece54 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 54=true := by decide +kernel
private theorem w0047_0006_piece55 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 55=true := by decide +kernel
private theorem w0047_0006 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0047_0006_piece48 w0047_0006_piece49) (join_windows (step := 12) (j := 25) w0047_0006_piece50 w0047_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0047_0006_piece52 w0047_0006_piece53) (join_windows (step := 12) (j := 27) w0047_0006_piece54 w0047_0006_piece55)))

private theorem w0047_0007_piece56 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 56=true := by decide +kernel
private theorem w0047_0007_piece57 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 57=true := by decide +kernel
private theorem w0047_0007_piece58 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 58=true := by decide +kernel
private theorem w0047_0007_piece59 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 59=true := by decide +kernel
private theorem w0047_0007_piece60 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 60=true := by decide +kernel
private theorem w0047_0007_piece61 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 61=true := by decide +kernel
private theorem w0047_0007_piece62 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 62=true := by decide +kernel
private theorem w0047_0007_piece63 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 63=true := by decide +kernel
private theorem w0047_0007 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0047_0007_piece56 w0047_0007_piece57) (join_windows (step := 12) (j := 29) w0047_0007_piece58 w0047_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0047_0007_piece60 w0047_0007_piece61) (join_windows (step := 12) (j := 31) w0047_0007_piece62 w0047_0007_piece63)))

private theorem w0047_0008_piece64 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 64=true := by decide +kernel
private theorem w0047_0008_piece65 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 65=true := by decide +kernel
private theorem w0047_0008_piece66 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 66=true := by decide +kernel
private theorem w0047_0008_piece67 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 67=true := by decide +kernel
private theorem w0047_0008_piece68 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 68=true := by decide +kernel
private theorem w0047_0008_piece69 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 69=true := by decide +kernel
private theorem w0047_0008_piece70 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 70=true := by decide +kernel
private theorem w0047_0008_piece71 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 71=true := by decide +kernel
private theorem w0047_0008 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0047_0008_piece64 w0047_0008_piece65) (join_windows (step := 12) (j := 33) w0047_0008_piece66 w0047_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0047_0008_piece68 w0047_0008_piece69) (join_windows (step := 12) (j := 35) w0047_0008_piece70 w0047_0008_piece71)))

private theorem w0047_0009_piece72 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 72=true := by decide +kernel
private theorem w0047_0009_piece73 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 73=true := by decide +kernel
private theorem w0047_0009_piece74 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 74=true := by decide +kernel
private theorem w0047_0009_piece75 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 75=true := by decide +kernel
private theorem w0047_0009_piece76 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 76=true := by decide +kernel
private theorem w0047_0009_piece77 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 77=true := by decide +kernel
private theorem w0047_0009_piece78 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 78=true := by decide +kernel
private theorem w0047_0009_piece79 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 79=true := by decide +kernel
private theorem w0047_0009 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0047_0009_piece72 w0047_0009_piece73) (join_windows (step := 12) (j := 37) w0047_0009_piece74 w0047_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0047_0009_piece76 w0047_0009_piece77) (join_windows (step := 12) (j := 39) w0047_0009_piece78 w0047_0009_piece79)))

private theorem w0047_0010_piece80 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 80=true := by decide +kernel
private theorem w0047_0010_piece81 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 81=true := by decide +kernel
private theorem w0047_0010_piece82 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 82=true := by decide +kernel
private theorem w0047_0010_piece83 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 83=true := by decide +kernel
private theorem w0047_0010_piece84 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 84=true := by decide +kernel
private theorem w0047_0010_piece85 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 85=true := by decide +kernel
private theorem w0047_0010_piece86 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 86=true := by decide +kernel
private theorem w0047_0010_piece87 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 87=true := by decide +kernel
private theorem w0047_0010 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0047_0010_piece80 w0047_0010_piece81) (join_windows (step := 12) (j := 41) w0047_0010_piece82 w0047_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0047_0010_piece84 w0047_0010_piece85) (join_windows (step := 12) (j := 43) w0047_0010_piece86 w0047_0010_piece87)))

private theorem w0047_0011_piece88 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 88=true := by decide +kernel
private theorem w0047_0011_piece89 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 89=true := by decide +kernel
private theorem w0047_0011_piece90 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 90=true := by decide +kernel
private theorem w0047_0011_piece91 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 91=true := by decide +kernel
private theorem w0047_0011_piece92 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 92=true := by decide +kernel
private theorem w0047_0011_piece93 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 93=true := by decide +kernel
private theorem w0047_0011_piece94 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 94=true := by decide +kernel
private theorem w0047_0011_piece95 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 95=true := by decide +kernel
private theorem w0047_0011 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0047_0011_piece88 w0047_0011_piece89) (join_windows (step := 12) (j := 45) w0047_0011_piece90 w0047_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0047_0011_piece92 w0047_0011_piece93) (join_windows (step := 12) (j := 47) w0047_0011_piece94 w0047_0011_piece95)))

private theorem w0047_0012_piece96 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 96=true := by decide +kernel
private theorem w0047_0012_piece97 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 97=true := by decide +kernel
private theorem w0047_0012_piece98 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 98=true := by decide +kernel
private theorem w0047_0012_piece99 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 99=true := by decide +kernel
private theorem w0047_0012_piece100 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 100=true := by decide +kernel
private theorem w0047_0012_piece101 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 101=true := by decide +kernel
private theorem w0047_0012_piece102 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 102=true := by decide +kernel
private theorem w0047_0012_piece103 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 103=true := by decide +kernel
private theorem w0047_0012 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0047_0012_piece96 w0047_0012_piece97) (join_windows (step := 12) (j := 49) w0047_0012_piece98 w0047_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0047_0012_piece100 w0047_0012_piece101) (join_windows (step := 12) (j := 51) w0047_0012_piece102 w0047_0012_piece103)))

private theorem w0047_0013_piece104 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 104=true := by decide +kernel
private theorem w0047_0013_piece105 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 105=true := by decide +kernel
private theorem w0047_0013_piece106 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 106=true := by decide +kernel
private theorem w0047_0013_piece107 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 107=true := by decide +kernel
private theorem w0047_0013_piece108 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 108=true := by decide +kernel
private theorem w0047_0013_piece109 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 109=true := by decide +kernel
private theorem w0047_0013_piece110 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 110=true := by decide +kernel
private theorem w0047_0013_piece111 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 111=true := by decide +kernel
private theorem w0047_0013 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0047_0013_piece104 w0047_0013_piece105) (join_windows (step := 12) (j := 53) w0047_0013_piece106 w0047_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0047_0013_piece108 w0047_0013_piece109) (join_windows (step := 12) (j := 55) w0047_0013_piece110 w0047_0013_piece111)))

private theorem w0047_0014_piece112 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 112=true := by decide +kernel
private theorem w0047_0014_piece113 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 113=true := by decide +kernel
private theorem w0047_0014_piece114 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 114=true := by decide +kernel
private theorem w0047_0014_piece115 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 115=true := by decide +kernel
private theorem w0047_0014_piece116 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 116=true := by decide +kernel
private theorem w0047_0014_piece117 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 117=true := by decide +kernel
private theorem w0047_0014_piece118 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 118=true := by decide +kernel
private theorem w0047_0014_piece119 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 119=true := by decide +kernel
private theorem w0047_0014 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) w0047_0014_piece112 w0047_0014_piece113) (join_windows (step := 12) (j := 57) w0047_0014_piece114 w0047_0014_piece115)) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) w0047_0014_piece116 w0047_0014_piece117) (join_windows (step := 12) (j := 59) w0047_0014_piece118 w0047_0014_piece119)))

private theorem w0047_0015_piece120 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 120=true := by decide +kernel
private theorem w0047_0015_piece121 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 121=true := by decide +kernel
private theorem w0047_0015_piece122 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 122=true := by decide +kernel
private theorem w0047_0015_piece123 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 123=true := by decide +kernel
private theorem w0047_0015_piece124 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 124=true := by decide +kernel
private theorem w0047_0015_piece125 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 125=true := by decide +kernel
private theorem w0047_0015_piece126 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 126=true := by decide +kernel
private theorem w0047_0015_piece127 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 127=true := by decide +kernel
private theorem w0047_0015 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) (join_windows (step := 12) (j := 60) w0047_0015_piece120 w0047_0015_piece121) (join_windows (step := 12) (j := 61) w0047_0015_piece122 w0047_0015_piece123)) (join_windows (step := 24) (j := 31) (join_windows (step := 12) (j := 62) w0047_0015_piece124 w0047_0015_piece125) (join_windows (step := 12) (j := 63) w0047_0015_piece126 w0047_0015_piece127)))

private theorem w0047_0016_piece128 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 128=true := by decide +kernel
private theorem w0047_0016_piece129 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 129=true := by decide +kernel
private theorem w0047_0016_piece130 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 130=true := by decide +kernel
private theorem w0047_0016_piece131 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 131=true := by decide +kernel
private theorem w0047_0016_piece132 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 132=true := by decide +kernel
private theorem w0047_0016_piece133 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 133=true := by decide +kernel
private theorem w0047_0016_piece134 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 134=true := by decide +kernel
private theorem w0047_0016_piece135 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 135=true := by decide +kernel
private theorem w0047_0016 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) (join_windows (step := 12) (j := 64) w0047_0016_piece128 w0047_0016_piece129) (join_windows (step := 12) (j := 65) w0047_0016_piece130 w0047_0016_piece131)) (join_windows (step := 24) (j := 33) (join_windows (step := 12) (j := 66) w0047_0016_piece132 w0047_0016_piece133) (join_windows (step := 12) (j := 67) w0047_0016_piece134 w0047_0016_piece135)))

private theorem w0047_0017_piece136 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 136=true := by decide +kernel
private theorem w0047_0017_piece137 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 137=true := by decide +kernel
private theorem w0047_0017_piece138 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 138=true := by decide +kernel
private theorem w0047_0017_piece139 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 139=true := by decide +kernel
private theorem w0047_0017_piece140 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 140=true := by decide +kernel
private theorem w0047_0017_piece141 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 141=true := by decide +kernel
private theorem w0047_0017_piece142 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 142=true := by decide +kernel
private theorem w0047_0017_piece143 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 143=true := by decide +kernel
private theorem w0047_0017 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) (join_windows (step := 12) (j := 68) w0047_0017_piece136 w0047_0017_piece137) (join_windows (step := 12) (j := 69) w0047_0017_piece138 w0047_0017_piece139)) (join_windows (step := 24) (j := 35) (join_windows (step := 12) (j := 70) w0047_0017_piece140 w0047_0017_piece141) (join_windows (step := 12) (j := 71) w0047_0017_piece142 w0047_0017_piece143)))

private theorem w0047_0018_piece144 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 144=true := by decide +kernel
private theorem w0047_0018_piece145 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 145=true := by decide +kernel
private theorem w0047_0018_piece146 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 146=true := by decide +kernel
private theorem w0047_0018_piece147 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 147=true := by decide +kernel
private theorem w0047_0018_piece148 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 148=true := by decide +kernel
private theorem w0047_0018_piece149 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 149=true := by decide +kernel
private theorem w0047_0018_piece150 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 150=true := by decide +kernel
private theorem w0047_0018_piece151 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 151=true := by decide +kernel
private theorem w0047_0018 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) (join_windows (step := 12) (j := 72) w0047_0018_piece144 w0047_0018_piece145) (join_windows (step := 12) (j := 73) w0047_0018_piece146 w0047_0018_piece147)) (join_windows (step := 24) (j := 37) (join_windows (step := 12) (j := 74) w0047_0018_piece148 w0047_0018_piece149) (join_windows (step := 12) (j := 75) w0047_0018_piece150 w0047_0018_piece151)))

private theorem w0047_0019_piece152 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 152=true := by decide +kernel
private theorem w0047_0019_piece153 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 153=true := by decide +kernel
private theorem w0047_0019_piece154 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 154=true := by decide +kernel
private theorem w0047_0019_piece155 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 155=true := by decide +kernel
private theorem w0047_0019_piece156 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 156=true := by decide +kernel
private theorem w0047_0019_piece157 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 157=true := by decide +kernel
private theorem w0047_0019_piece158 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 158=true := by decide +kernel
private theorem w0047_0019_piece159 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 159=true := by decide +kernel
private theorem w0047_0019 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) (join_windows (step := 12) (j := 76) w0047_0019_piece152 w0047_0019_piece153) (join_windows (step := 12) (j := 77) w0047_0019_piece154 w0047_0019_piece155)) (join_windows (step := 24) (j := 39) (join_windows (step := 12) (j := 78) w0047_0019_piece156 w0047_0019_piece157) (join_windows (step := 12) (j := 79) w0047_0019_piece158 w0047_0019_piece159)))

private theorem w0047_0020_piece160 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 160=true := by decide +kernel
private theorem w0047_0020_piece161 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 161=true := by decide +kernel
private theorem w0047_0020_piece162 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 162=true := by decide +kernel
private theorem w0047_0020_piece163 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 163=true := by decide +kernel
private theorem w0047_0020_piece164 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 164=true := by decide +kernel
private theorem w0047_0020_piece165 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 165=true := by decide +kernel
private theorem w0047_0020_piece166 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 166=true := by decide +kernel
private theorem w0047_0020_piece167 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 167=true := by decide +kernel
private theorem w0047_0020 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) (join_windows (step := 12) (j := 80) w0047_0020_piece160 w0047_0020_piece161) (join_windows (step := 12) (j := 81) w0047_0020_piece162 w0047_0020_piece163)) (join_windows (step := 24) (j := 41) (join_windows (step := 12) (j := 82) w0047_0020_piece164 w0047_0020_piece165) (join_windows (step := 12) (j := 83) w0047_0020_piece166 w0047_0020_piece167)))

private theorem w0047_0021_piece168 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 168=true := by decide +kernel
private theorem w0047_0021_piece169 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 169=true := by decide +kernel
private theorem w0047_0021_piece170 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 170=true := by decide +kernel
private theorem w0047_0021_piece171 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 171=true := by decide +kernel
private theorem w0047_0021_piece172 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 172=true := by decide +kernel
private theorem w0047_0021_piece173 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 173=true := by decide +kernel
private theorem w0047_0021_piece174 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 174=true := by decide +kernel
private theorem w0047_0021_piece175 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 175=true := by decide +kernel
private theorem w0047_0021 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) (join_windows (step := 12) (j := 84) w0047_0021_piece168 w0047_0021_piece169) (join_windows (step := 12) (j := 85) w0047_0021_piece170 w0047_0021_piece171)) (join_windows (step := 24) (j := 43) (join_windows (step := 12) (j := 86) w0047_0021_piece172 w0047_0021_piece173) (join_windows (step := 12) (j := 87) w0047_0021_piece174 w0047_0021_piece175)))

private theorem w0047_0022_piece176 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 176=true := by decide +kernel
private theorem w0047_0022_piece177 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 177=true := by decide +kernel
private theorem w0047_0022_piece178 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 178=true := by decide +kernel
private theorem w0047_0022_piece179 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 179=true := by decide +kernel
private theorem w0047_0022_piece180 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 180=true := by decide +kernel
private theorem w0047_0022_piece181 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 181=true := by decide +kernel
private theorem w0047_0022_piece182 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 182=true := by decide +kernel
private theorem w0047_0022_piece183 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 12 183=true := by decide +kernel
private theorem w0047_0022 : Machine.window 12 0 Numbers.base0047 PriceData.ledger0047 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) (join_windows (step := 12) (j := 88) w0047_0022_piece176 w0047_0022_piece177) (join_windows (step := 12) (j := 89) w0047_0022_piece178 w0047_0022_piece179)) (join_windows (step := 24) (j := 45) (join_windows (step := 12) (j := 90) w0047_0022_piece180 w0047_0022_piece181) (join_windows (step := 12) (j := 91) w0047_0022_piece182 w0047_0022_piece183)))

theorem batch0047_0000 : Machine.batch 12 0 Numbers.base0047 PriceData.ledger0047 96 0 23=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0047_0000) w0047_0001) w0047_0002) w0047_0003) w0047_0004) w0047_0005) w0047_0006) w0047_0007) w0047_0008) w0047_0009) w0047_0010) w0047_0011) w0047_0012) w0047_0013) w0047_0014) w0047_0015) w0047_0016) w0047_0017) w0047_0018) w0047_0019) w0047_0020) w0047_0021) w0047_0022)

end Levine.BookPair.IntegerChecks
