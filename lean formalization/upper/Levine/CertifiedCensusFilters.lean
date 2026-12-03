import Levine.UpperIncidenceCensus
import Levine.RankSevenPhysicalRows

/-! The listed rank-seven rows are excluded by prices. Incidence tests in the middle ranks apply to the
entire physical graph, including any additional hats read by the rule. -/
namespace Levine.CertifiedCensus

open SpaceCensus PhysicalChartRanks

def seven (k : ℕ) := RankSeven.PhysicalRows.rows.any (fun a => a.val==k)

def beforeIncidence (r k : ℕ) := r != 2 && PhysicalCuts.remaining r k && (r != 7 || !seven k)

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
theorem counts_before_incidence : [3,4,5,6,7].map (fun r => ((List.range (Archive.count r)).filter (beforeIncidence r)).length)
    = [1480,5906,2523,508,13] := by decide +kernel

def remaining (r k : ℕ) := r != 2 && IncidenceCensus.remaining r k && (r != 7 || !seven k)

def Required : Prop := ∀ r,3 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val=true → Checked (Archive.basis r k.val)

theorem incidence_of_two (twoChecked : ∀ k : Fin (Archive.count 2), Checked (Archive.basis 2 k.val))
    (rest : Required) : IncidenceCensus.Required := by
  intro r lo hi k prev
  by_cases two : r=2
  · subst r; exact twoChecked k
  have lower : 3≤r := by omega
  by_cases rank : r=7
  · subst r
    cases h : seven k.val with
    | false => exact rest 7 lower hi k (by simp [remaining,prev,h])
    | true =>
      obtain ⟨a,ha,eq⟩ := List.any_eq_true.mp h
      exact RankSeven.PhysicalRows.checked k ((Fin.ext (beq_iff_eq.mp eq) : a=k) ▸ ha)
  · exact rest r lower hi k (by simp [remaining,prev,two,rank])

end Levine.CertifiedCensus
