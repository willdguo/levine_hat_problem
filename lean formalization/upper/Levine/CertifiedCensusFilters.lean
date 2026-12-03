import Levine.UpperIncidenceCensus
import Levine.RankSevenPhysicalRows

/-! The listed rank-seven rows are excluded by prices. Incidence tests in the middle ranks apply to the
entire physical graph, including any additional hats read by the rule. -/
namespace Levine.CertifiedCensus

open SpaceCensus PhysicalChartRanks

def seven (k : ℕ) := RankSeven.PhysicalRows.rows.any (fun a => a.val==k)

def beforeIncidence (r k : ℕ) := r != 2 && PhysicalCuts.remaining r k && (r != 7 || !seven k)

def unresolvedSevenCount :=
  ((List.finRange 37).filter fun k => !RankSeven.PhysicalRows.rows.contains k).length

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
theorem before_seven :
    ((List.range (Archive.count 7)).filter (beforeIncidence 7)).length = unresolvedSevenCount := by
  decide +kernel

theorem counts_before_incidence : [3,4,5,6,7].map (fun r => ((List.range (Archive.count r)).filter (beforeIncidence r)).length)
    = [1480,5906,2523,508,unresolvedSevenCount] := by
  have old := congrArg (fun xs : List ℕ => (xs.drop 1).take 4) PhysicalCuts.counts
  change [3,4,5,6].map (fun r => ((List.range (Archive.count r)).filter (PhysicalCuts.remaining r)).length) =
    [1480,5906,2523,508] at old
  have mid : [3,4,5,6].map (fun r => ((List.range (Archive.count r)).filter (beforeIncidence r)).length) =
      [1480,5906,2523,508] := by
    refine Eq.trans (List.map_congr_left ?_) old
    intro r hr
    have eq : beforeIncidence r = PhysicalCuts.remaining r := by
      funext k
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
      rcases hr with rfl | rfl | rfl | rfl <;> simp [beforeIncidence]
    rw [eq]
  have h := congrArg (fun xs : List ℕ => xs ++ [((List.range (Archive.count 7)).filter (beforeIncidence 7)).length]) mid
  simpa only [List.map_cons, List.map_nil, List.cons_append, List.nil_append, before_seven] using h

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
