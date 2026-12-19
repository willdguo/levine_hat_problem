import Levine.RankThreeSignedPrice
import Levine.RankThreeSparsePairs

/-! Complementing a word preserves the cut and the translated width table.
We check the pairing in the input and add just the first half of the tables.
The output is the original signed layout certificate. -/
namespace Levine.RankThreeSigned

open LowSigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open private allWords from Levine.RankThreeSparseUniform
open private entries from Levine.RankThreeSparseScan
open private rotated force_eq translate_eq sumPairs_eq from Levine.RankThreeSparseFast
open private paidPairs mirror rotate_mirror from Levine.RankThreeSparsePairs
open private balanced balanced_value from Levine.LowSignedUniformArithmetic

set_option exponentiation.threshold 4096
set_option maxRecDepth 65536

private def folded (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) : Bool :=
  let xs := tags.toList.zipIdx
  let half := xs.take (xs.length/2)
  (tags.size == 2^L.count && xs.all (fun p => (bank p.1).cut == L.cutAt p.2)) &&
    (xs == half ++ half.reverse.map (mirror L)) &&
    ((below (paidPairs L bank half) (6*2^L.count+1) &&& nativeMask) == nativeMask)

private theorem folded_sound (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ)
    (ok : folded L bank tags = true) : L.uniformOK bank tags 0 = true := by
  simp only [folded, Bool.and_eq_true, beq_iff_eq] at ok
  obtain ⟨⟨⟨size, cuts⟩, pairs⟩, paid⟩ := ok
  have eq : tags.toList.zipIdx.map (rotated L bank) = List.ofFn (L.rowTable bank tags) := by
    rw [entries L tags size, allWords, List.map_map, List.ofFn_eq_map]
    congr 1
    funext x
    simp only [Function.comp_apply, rotated, force_eq, Layout.rowTable]
    apply congrArg (fun f => List.map f (bank tags[x.val]!).table)
    funext m
    exact translate_eq (code (GradientSyndrome.key (L.negAt x.val))) m 11
  let half := tags.toList.zipIdx.take (tags.toList.zipIdx.length/2)
  change tags.toList.zipIdx = half ++ half.reverse.map (mirror L) at pairs
  have widths (z : Code) : value (L.totalTable bank tags) z = value (paidPairs L bank half) z := by
    rw [Layout.totalTable, ← eq, pairs, paidPairs, value, sumPairs_eq, balanced_value, balanced_value]
    have same : rotated L bank ∘ mirror L = rotated L bank := funext (rotate_mirror L bank)
    rw [List.map_append, List.map_map (g := rotated L bank), same, List.map_reverse,
      List.map_append, List.map_reverse, List.sum_append, List.sum_reverse]
    simp [bitVal, Nat.two_mul]
  refine Bool.and_eq_true_iff.mpr ⟨?_, beq_iff_eq.mpr ?_⟩
  · rw [entries L tags size, List.all_map] at cuts
    exact cuts
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.or_zero, Nat.testBit_and]
  by_cases h : i < 1024
  · have nz : nativeMask.testBit i = true :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_true h)
    have bit := congrArg (fun m : ℕ => m.testBit i) paid
    simp only [Nat.testBit_and, nz, Bool.and_true] at bit ⊢
    let z := code ⟨i,h⟩
    apply (below_spec _ _ z).mpr
    rw [widths]
    exact (below_spec _ _ z).mp bit
  · have off : nativeMask.testBit i = false :=
      (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_false h)
    simp [off]

def Record.fastTest (r : Record) :=
  decide (r.layout.Reads r.stars) && folded r.layout profileAt r.tags

theorem Record.of_fastTest {r : Record} (h : r.fastTest = true) : r.test = true := by
  obtain ⟨reads, ok⟩ := Bool.and_eq_true_iff.mp h
  exact Bool.and_eq_true_iff.mpr ⟨reads, folded_sound _ _ _ ok⟩

end Levine.RankThreeSigned
