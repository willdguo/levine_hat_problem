import Levine.SignedStarTerminal
import Levine.RankThreeSparsePairs
import Levine.RankThreeCutWords

/-! The normalized orientation key is unchanged by reversing all local hats.
Check the involution on the array of cut addresses and price only one word
from each pair. Unlike a sparse price, this test requires no external table
of caps for the cuts that were omitted. -/
namespace Levine.SignedStarTerminal

open LowSigned LowUnsigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open RankThreeLowModel
open private mirror paidPairs rotate_mirror from Levine.RankThreeSparsePairs
open private rotated force_eq translate_eq sumPairs_eq from Levine.RankThreeSparseFast
open private entries from Levine.RankThreeSparseScan
open private allWords from Levine.RankThreeSparseUniform
open private balanced_value from Levine.LowSignedUniformArithmetic

set_option exponentiation.threshold 2048
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000

def paired (r : Row) (bank : ℕ → Profile) :=
  let tags := r.tags.toList
  let xs := tags.zipIdx
  let half := xs.take (xs.length/2)
  let labels := tags.map fun t => (bank t).cut
  ((labels == (cuts r.stars).toList && labels.all (fun c => decide (c < 32768))) &&
    (xs == half ++ half.reverse.map (mirror r.layout))) &&
    (((below (paidPairs r.layout bank half) (6*2^r.layout.count+1) ||| r.exception) &&&
      nativeMask) == nativeMask)

private theorem total (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ)
    (half : List (ℕ × ℕ)) (size : tags.size = 2^L.count)
    (pairs : tags.toList.zipIdx = half ++ half.reverse.map (mirror L)) (z : Code) :
    value (L.totalTable bank tags) z = value (paidPairs L bank half) z := by
  have rows : List.ofFn (L.rowTable bank tags) =
      tags.toList.zipIdx.map (rotated L bank) := by
    rw [entries L tags size, List.map_map, List.ofFn_eq_map]
    apply congrArg (fun f => List.map f (List.finRange (2^L.count)))
    funext x
    simp only [Function.comp_apply, rotated, force_eq, Layout.rowTable]
    apply congrArg (fun f => List.map f (bank tags[x.val]!).table)
    funext m
    exact (translate_eq (code (GradientSyndrome.key (L.negAt x.val))) m 11).symm
  rw [Layout.totalTable, rows, pairs, paidPairs, value, sumPairs_eq,
    balanced_value, balanced_value]
  have same : rotated L bank ∘ mirror L = rotated L bank := funext (rotate_mirror L bank)
  rw [List.map_append, List.map_map (g := rotated L bank), same, List.map_reverse, List.map_append,
    List.map_reverse, List.sum_append, List.sum_reverse]
  simp [bitVal, Nat.two_mul]

theorem uniform_of_paired (r : Row) (bank : ℕ → Profile) (shape : ShapeFacts r.layout r.stars)
    (ok : paired r bank = true) : r.layout.uniformOK bank r.tags r.exception = true := by
  simp only [paired, Bool.and_eq_true, beq_iff_eq] at ok
  obtain ⟨⟨⟨labels, bounded⟩, pairs⟩, paid⟩ := ok
  have size : r.tags.size = 2^r.layout.count := by
    have h := congrArg List.length labels
    simpa only [List.length_map, Array.length_toList, cuts_size, shape.length] using h
  rw [Layout.uniformOK, Bool.and_eq_true, beq_iff_eq]
  constructor
  · apply List.all_eq_true.mpr
    intro x _
    have tag : x.val < r.tags.size := size.symm ▸ x.isLt
    have word : x.val < (cuts r.stars).size := by rw [cuts_size, shape.length]; exact x.isLt
    have h := congrArg (fun xs : List ℕ => xs[x.val]!) labels
    have ix : x.val < (r.tags.toList.map fun t => (bank t).cut).length := by simpa using tag
    have iw : x.val < (cuts r.stars).toList.length := by simpa using word
    dsimp only at h
    rw [getElem!_pos (r.tags.toList.map fun t => (bank t).cut) x.val ix, getElem!_pos (cuts r.stars).toList x.val iw, List.getElem_map, Array.getElem_toList,
      Array.getElem_toList] at h
    rw [labels] at bounded
    have sm : (cuts r.stars)[x.val]! < 32768 := by
      rw [getElem!_pos (cuts r.stars) x.val word, ← Array.getElem_toList]
      exact of_decide_eq_true (List.all_eq_true.mp bounded _ (List.getElem_mem iw))
    rw [beq_iff_eq, ← cut_word shape x sm, getElem!_pos r.tags x.val tag, getElem!_pos (cuts r.stars) x.val word]
    exact h
  · apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    by_cases h : i < 1024
    · have nz : nativeMask.testBit i = true :=
        (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_true h)
      have bit := congrArg (fun m : ℕ => m.testBit i) paid
      simp only [Nat.testBit_and, nz, Bool.and_true, Nat.testBit_or, Bool.or_eq_true] at bit ⊢
      rcases bit with yes | yes
      · left
        let z := code ⟨i,h⟩
        apply (below_spec _ _ z).mpr
        rw [total _ _ _ _ size pairs z]
        exact (below_spec _ _ z).mp yes
      · exact Or.inr yes
    · have off : nativeMask.testBit i = false :=
        (Nat.testBit_two_pow_sub_one 1024 i).trans (decide_eq_false h)
      simp [off]

def Data.pairedCheck (d : Data) (bank : ℕ → Profile) (prices : ℕ → MatrixProfile) :=
  shapeOK d.row.layout d.row.stars &&
  paired d.row bank &&
  d.row.special.all (fun v => (prices v.2).raw.fits d.row.layout v.1) &&
  d.row.terminal.all (fun z => decide ((d.row.number, z.val) ∈ d.links)) &&
  d.targets.all fun p => decide (RawPhysical.target p.2.val = ⟨p.1.val, d.row.stars⟩)

theorem Data.checked {d : Data} {bank : ℕ → Profile} {prices : ℕ → MatrixProfile}
    (ok : d.pairedCheck bank prices = true) : d.check bank prices = true := by
  simp only [Data.pairedCheck, Bool.and_eq_true] at ok
  obtain ⟨⟨⟨⟨shape, uniform⟩, special⟩, ends⟩, targets⟩ := ok
  have facts := facts_of_check shape
  simp only [Data.check, Row.matrixChecked, Bool.and_eq_true]
  exact ⟨⟨shape, ⟨⟨⟨decide_eq_true (reads_of_shape facts), uniform_of_paired _ _ facts uniform⟩,
    special⟩, ends⟩⟩, targets⟩

end Levine.SignedStarTerminal
