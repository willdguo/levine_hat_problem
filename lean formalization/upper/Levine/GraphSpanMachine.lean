import Levine.GraphSpanPrices

/-! For each chart the input supplies vertex masks grouped by their least
edge, the linear chart address of each mask, and the marked prices used at
its leaves. Every finite comparison has a separate soundness condition. -/
namespace Levine.GraphCutSpan
open GraphicMinor.Codes (Code)
open QuotientBridge

def Chart.run {r : ℕ} (c : Chart r) (terminal : ℕ → List ℕ → Bool) :=
  visit c.family c.tag (c.stop terminal) 30 0 0 15 0 1 []

end Levine.GraphCutSpan

namespace Levine.GraphCutSpan
open Anchor CutSpace
open private restore_labels from Levine.StarPhysical

/-- A change in list order retains separate physical hats even when several
stars agree. -/
theorem pattern_perm {n : ℕ} {i j : Point → Fin n} {s t : List ℕ}
    (p : LowStarChart.Pattern i j s) (h : s.Perm t) : Nonempty (LowStarChart.Pattern i j t) := by
  obtain ⟨ys, names, perm⟩ := restore_labels p.tag h p.hats p.names
  exact ⟨⟨ys, p.tag, perm.nodup_iff.mpr p.distinct, names, p.reads,
    fun v => ⟨perm.mem_iff.mpr (p.ends v).1, perm.mem_iff.mpr (p.ends v).2⟩⟩⟩

theorem LayoutIndex.found (index : LayoutIndex) {record : ℕ → List ℕ} {s : List ℕ}
    (yes : index.hits record s = true) {n : ℕ} {i j : Point → Fin n} (p : LowStarChart.Pattern i j s) :
    ∃ id, Nonempty (LowStarChart.Pattern i j (record id)) := by
  let sorted := s.mergeSort
  have eq : record (index.find sorted) = sorted := beq_iff_eq.mp yes
  refine ⟨index.find sorted, ?_⟩
  rw [eq]
  exact pattern_perm p (List.mergeSort_perm ..).symm

end Levine.GraphCutSpan
