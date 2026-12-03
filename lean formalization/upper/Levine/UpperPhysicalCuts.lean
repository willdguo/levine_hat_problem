import Levine.UpperScreenedMixed
import Levine.FullCutCharts
import Levine.RankSevenVerified

/-! The graph classification now uses the cost of a shortest lift at full
cut rank, as well as the prices proved for individual rank-seven rows. -/
namespace Levine.PhysicalCuts

open SpaceCensus PhysicalChartRanks

def seven (k : ℕ) : Bool := RankSeven.Verified.rows.any (fun a => a.val == k)

def remaining (r k : ℕ) : Bool :=
  ScreenedCharts.remaining r k && (r != 5 || !RankFiveMass.heavy k) && (r != 7 || !seven k)

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
/-- The counts include only representatives still required by this theorem. -/
theorem counts : [2,3,4,5,6,7].map (fun r => ((List.range (Archive.count r)).filter (remaining r)).length)
    = [112,1480,5906,2523,508,21] := by decide +kernel

def Required : Prop := ∀ r, 2 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val = true → Checked (Archive.basis r k.val)

private theorem seven_mem (k : Fin 37) (h : seven k.val = true) : k ∈ RankSeven.Verified.rows := by
  obtain ⟨a,ha,e⟩ := List.any_eq_true.mp h
  exact (Fin.ext (beq_iff_eq.mp e) : a = k) ▸ ha

theorem screened (rest : Required) : ScreenedCharts.Required := by
  intro r lo hi k prev
  by_cases r5 : r=5
  · subst r
    cases e : RankFiveMass.heavy k.val with
    | true => exact FullCutCharts.five k e
    | false => exact rest 5 lo hi k (by simp [remaining,prev,e])
  · by_cases r7 : r=7
    · subst r
      cases e : seven k.val with
      | true => exact RankSeven.Verified.checked k (seven_mem k e)
      | false => exact rest 7 lo hi k (by simp [remaining,prev,e])
    · exact rest r lo hi k (by simp [remaining,prev,r5,r7])

end Levine.PhysicalCuts

namespace Levine

theorem unrestrictedUpperBound_of_physical_cuts_and_book_pairs (graphs : PhysicalCuts.Required)
    (books : CorePrices.DistinctPairChecks (fun k => 4 ≤ k.val)) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_remaining_charts_and_book_pairs (PhysicalCuts.screened graphs) books

end Levine
