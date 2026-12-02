import Levine.SevenProductHalfCore

/-! Checked bounds on the digits in each stored chart, and the lookup
of each actual cost row in its allowed sign class. -/
namespace Levine.SevenProduct.EnvelopeProof
open CutSpace FiniteGame Finset
open scoped BigOperators Classical
set_option maxRecDepth 65536
set_option maxHeartbeats 24000000

private theorem chart00 : chartTest 0=true := by decide +kernel
private theorem chart01 : chartTest 1=true := by decide +kernel
private theorem chart02 : chartTest 2=true := by decide +kernel
private theorem chart03 : chartTest 3=true := by decide +kernel
private theorem chart04 : chartTest 4=true := by decide +kernel
private theorem chart05 : chartTest 5=true := by decide +kernel
private theorem chart06 : chartTest 6=true := by decide +kernel
private theorem chart07 : chartTest 7=true := by decide +kernel
private theorem chart08 : chartTest 8=true := by decide +kernel
private theorem chart09 : chartTest 9=true := by decide +kernel
private theorem chart10 : chartTest 10=true := by decide +kernel
private theorem chart11 : chartTest 11=true := by decide +kernel
private theorem chart12 : chartTest 12=true := by decide +kernel
private theorem chart13 : chartTest 13=true := by decide +kernel
private theorem chart14 : chartTest 14=true := by decide +kernel
private theorem chart15 : chartTest 15=true := by decide +kernel
private theorem chart16 : chartTest 16=true := by decide +kernel
private theorem chart17 : chartTest 17=true := by decide +kernel
private theorem chart18 : chartTest 18=true := by decide +kernel
private theorem chart19 : chartTest 19=true := by decide +kernel
private theorem chart20 : chartTest 20=true := by decide +kernel
private theorem chart21 : chartTest 21=true := by decide +kernel
private theorem chart22 : chartTest 22=true := by decide +kernel
private theorem chart23 : chartTest 23=true := by decide +kernel
private theorem chart24 : chartTest 24=true := by decide +kernel
private theorem chart25 : chartTest 25=true := by decide +kernel
private theorem chart26 : chartTest 26=true := by decide +kernel
private theorem chart27 : chartTest 27=true := by decide +kernel
private theorem chart28 : chartTest 28=true := by decide +kernel
private theorem chart29 : chartTest 29=true := by decide +kernel

private theorem allCharts (k : Fin 30) : chartTest k=true := by
  fin_cases k
  · exact chart00
  · exact chart01
  · exact chart02
  · exact chart03
  · exact chart04
  · exact chart05
  · exact chart06
  · exact chart07
  · exact chart08
  · exact chart09
  · exact chart10
  · exact chart11
  · exact chart12
  · exact chart13
  · exact chart14
  · exact chart15
  · exact chart16
  · exact chart17
  · exact chart18
  · exact chart19
  · exact chart20
  · exact chart21
  · exact chart22
  · exact chart23
  · exact chart24
  · exact chart25
  · exact chart26
  · exact chart27
  · exact chart28
  · exact chart29

theorem checkedData (k : Fin 30) (u : Square) (b : Bool) : data k u b=true := by
  have h := allCharts k
  simp only [chartTest,Bool.and_eq_true] at h
  have both := List.all_eq_true.mp h.1 u (List.mem_finRange u)
  simp only [Bool.and_eq_true] at both
  cases b
  · exact both.1
  · exact both.2

private theorem state_checks (k : Fin 30) (s : State) :
    Cache.raw k s=representative (rawIndex k s) ∧
    (List.finRange 8).all (fun u => permits (envelopeIndex k u (negative u s)) (rawIndex k s))=true := by
  have h := allCharts k
  simp only [chartTest,Bool.and_eq_true] at h
  have both := List.all_eq_true.mp h.2 s (List.mem_finRange s)
  simpa only [Bool.and_eq_true,beq_iff_eq] using both

theorem raw_correct (k : Fin 30) (s : State) :
    Cache.raw k s=representative (rawIndex k s) := (state_checks k s).1

theorem occurring (k : Fin 30) (u : Square) (s : State) :
    permits (envelopeIndex k u (negative u s)) (rawIndex k s)=true :=
  List.all_eq_true.mp (state_checks k s).2 u (List.mem_finRange u)

end Levine.SevenProduct.EnvelopeProof
