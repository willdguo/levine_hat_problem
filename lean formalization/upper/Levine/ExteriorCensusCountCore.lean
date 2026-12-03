import Levine.ExteriorCensus
import Levine.MarkedCensusMiddle

/-! Counts after the rank-three and rank-four exterior price tables.
The two-normal tests can reduce the rank-four count further. -/
namespace Levine.ExteriorCensus

open SpaceCensus
open private marked_eq from Levine.MarkedCensusMiddle
open private remaining_three selectedThree applies from Levine.MarkedCensusThree
open private choices_in_order from Levine.RankThreeSingleCharts
open private packedChoices from Levine.RankThreeSingleMarks

set_option maxRecDepth 65536
set_option maxHeartbeats 0

private def received (r k : ℕ) :=
  match r with
  | 3 => RankThreeHyperplanePrices.selected k || RankThreeHyperplaneLinearPrices.selected k
  | 4 => RankFourHyperplanePrices.selected k || RankFourHyperplaneLinearPrices.selected k
  | _ => false

private theorem bool_row {s t : Bool} (h : s = true → t = true) : (s && t) = s := by
  cases s <;> simp_all

structure VerifiedThree : Prop where
  discrete : ∀ k : Fin (Archive.count 3), RankThreeHyperplanePrices.selected k.val = true →
    RankThreeHyperplanePrices.test k.val = true
  linear : ∀ k : Fin (Archive.count 3), RankThreeHyperplaneLinearPrices.selected k.val = true →
    RankThreeHyperplaneLinearPrices.test k.val = true

structure VerifiedFour : Prop where
  discrete : ∀ k : Fin (Archive.count 4), RankFourHyperplanePrices.selected k.val = true →
    RankFourHyperplanePrices.test k.val = true
  linear : ∀ k : Fin (Archive.count 4), RankFourHyperplaneLinearPrices.selected k.val = true →
    RankFourHyperplaneLinearPrices.test k.val = true

private theorem paid_three (tables : VerifiedThree) (k : Fin (Archive.count 3)) :
    paid 3 k.val = received 3 k.val := by
  simp only [paid, received, bool_row (tables.discrete k), bool_row (tables.linear k)]

private theorem paid_four (tables : VerifiedFour) (k : Fin (Archive.count 4)) :
    paid 4 k.val = received 4 k.val := by
  simp only [paid, received, bool_row (tables.discrete k), bool_row (tables.linear k)]

private def indexedThree (x : ℕ × ℕ) := applies x && !received 3 x.2

private theorem arithmeticThree :
    (packedChoices.toList.zipIdx.filter indexedThree).length = 911 := by decide +kernel

/-- The remaining rank-three graph hypothesis has exactly 911 representatives. -/
theorem three_count_of_tables (tables : VerifiedThree) : ((List.range (Archive.count 3)).filter (remaining 3)).length = 911 := by
  let xs := List.range (Archive.count 3)
  let index (k : ℕ) := (RankThreeMasks.choice k, k)
  have nodes : xs.map index = packedChoices.toList.zipIdx := by
    rw [← choices_in_order]
    apply List.ext_getElem
    · simp [xs]
    · intro k _ _
      simp only [xs, index, List.getElem_map, List.getElem_range, List.getElem_zipIdx, Nat.zero_add]
  have filter_eq : xs.filter (remaining 3) = xs.filter (indexedThree ∘ index) := by
    apply List.filter_congr
    intro k hk
    have bounded := List.mem_range.mp hk
    simp [remaining, PhysicalRemainder.remaining, PhysicalRemainder.twoNormals,
      paid_three tables ⟨k, bounded⟩, remaining_three ⟨k, bounded⟩, selectedThree, indexedThree, applies, index]
  have h := congrArg (fun ys : List (ℕ × ℕ) => (ys.filter indexedThree).length) nodes
  change ((xs.map index).filter indexedThree).length =
    (packedChoices.toList.zipIdx.filter indexedThree).length at h
  rw [arithmeticThree, List.filter_map, List.length_map, ← filter_eq] at h
  exact h

private def indexedFour (k : ℕ) :=
  CertifiedCensus.selectedRemaining 4 k && !RankFourMarked.selected k && !received 4 k

private theorem arithmeticFour :
    ((List.range (Archive.count 4)).filter indexedFour).length = 3091 := by decide +kernel

/-- At most 3,091 rank-four rows remain before accounting for prices on
intersections of two hyperplanes. -/
theorem four_count_le_of_tables (tables : VerifiedFour) : ((List.range (Archive.count 4)).filter (remaining 4)).length ≤ 3091 := by
  let xs := List.range (Archive.count 4)
  have keep (k : ℕ) (bounded : k < Archive.count 4) (h : remaining 4 k = true) :
      indexedFour k = true := by
    obtain ⟨physical, unpaid⟩ := Bool.and_eq_true_iff.mp h
    have old := (Bool.and_eq_true_iff.mp physical).1
    rw [MarkedCensus.remaining, CertifiedCensus.remaining_eq_selected 4 ⟨k, bounded⟩,
      marked_eq 4 ⟨k, bounded⟩] at old
    rw [paid_four tables ⟨k, bounded⟩] at unpaid
    exact Bool.and_eq_true_iff.mpr ⟨old, unpaid⟩
  have eq : (xs.filter indexedFour).filter (remaining 4) = xs.filter (remaining 4) := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro k hk
    cases h : remaining 4 k with
    | false => simp
    | true => simp [keep k (List.mem_range.mp hk) h]
  change (xs.filter (remaining 4)).length ≤ 3091
  rw [← arithmeticFour, ← eq]
  exact List.length_filter_le ..

end Levine.ExteriorCensus
