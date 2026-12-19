import Levine.GraphSpanIndexCore
import Levine.RankThreeLowCharts.Bridge
import Batteries.Tactic.OpenPrivate

/-! The numerical replays keep the original comparison with the entire
sorted list, including duplicate stars. The two insertion sorts agree on
every input. This permits the numerical worker to use only Lean core. -/
namespace Levine.RankThreeLowCharts

open GraphCutSpan SpaceCensus
open private place ordered from Levine.GraphSpanIndexCore

private theorem place_eq (a : Nat) (xs : List Nat) :
    place a xs = List.orderedInsert (· ≤ ·) a xs := by
  induction xs with
  | nil => rfl
  | cons b xs ih =>
    by_cases h : a ≤ b <;> simp [place, List.orderedInsert, h, ih]

private theorem ordered_eq (xs : List Nat) :
    ordered xs = List.insertionSort (· ≤ ·) xs := by
  induction xs with
  | nil => rfl
  | cons b xs ih => rw [ordered, List.insertionSort, place_eq, ih]

theorem findStars_eq (l : LayoutIndex) (record : Nat → List Nat) (s : List Nat) :
    l.findStars record s = l.lookupStars record s := by
  unfold LayoutIndex.findStars LayoutIndex.lookupStars
  rw [ordered_eq]

theorem of_insert (k : Nat) (bound : k < Archive.count 3) (t : Kernel.Table 3)
    (index : LayoutIndex) (valid : t.chart.valid k = true)
    (tags : t.agrees = true)
    (replayed : t.run (fun _ s => index.findStars (RankThreeLowData.stars k) s) = true) :
    Row k := by
  refine of_replay k bound t (some index) valid tags ?_
  have same : accept k (some index) = fun _ s => index.findStars (RankThreeLowData.stars k) s := by
    funext _ s
    exact (findStars_eq index _ s).symm
  rw [same]
  exact replayed

end Levine.RankThreeLowCharts
