import Levine.RankThreeLayoutFlat

/-! When no branch uses a signed layout, the chart proof depends only on
the recovered vertex stars and the exterior inequalities. -/
namespace Levine.RankThreePhysical

open SpaceCensus PhysicalChartRanks

private theorem IndexTable.find_empty (t : IndexTable) (empty : t.buckets = 0) (x : ℕ) :
    t.find x = 0 := by
  simp [IndexTable.find, empty]

private theorem signed_empty (t : IndexTable) (empty : t.buckets = 0) (rows : ℕ)
    (raw : ℕ → List ℕ) (s : List ℕ) : signedLookup t rows raw s = false := by
  simp [signedLookup, t.find_empty empty]

/-- Every high physical realization is excluded by an unsigned leaf whenever
the chart's signed dictionary is empty. -/
theorem ChartData.checkedFlatUnsigned (k : Fin (Archive.count 3)) (c : ChartData)
    (verified : c.verified k.val = true) (table : ℕ) (safe : LayoutClosure.Sound (allWords c.word) table)
    (empty : c.signed.buckets = 0) (rows : ℕ) (raw : ℕ → List ℕ)
    (searched : c.flatSearch table rows raw = true) : Checked (Archive.basis 3 k.val) := by
  have same : signedLookup c.signed 0 (fun _ => []) = signedLookup c.signed rows raw :=
    funext fun s => (signed_empty _ empty _ _ s).trans (signed_empty _ empty _ _ s).symm
  have yes : c.flatSearch table 0 (fun _ => []) = true := by
    simpa only [ChartData.flatSearch, same] using searched
  intro n i j distinct odd image f high
  exact c.checkedFlat k verified table safe 0 (fun _ => []) (fun a => Fin.elim0 a) yes
    i j distinct odd image f high

end Levine.RankThreePhysical
