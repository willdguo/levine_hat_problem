import Levine.RankThreeSparseUniform

/-! The constant part of the sparse price uses nearly every cut. Traverse
the generated cut list directly so kernel reduction only needs indexed
access for the small set of orientation-dependent profiles. -/
namespace Levine.RankThreeSparse

open LowSigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open private allWords use constant subtotal from Levine.RankThreeSparseUniform

private def scanConstant (tags : Array ℕ) (mask : ℕ) :=
  ((tags.toList.zipIdx.filter (fun p => !mask.testBit p.2)).map (fun p => cap p.1)).sum

def scan (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ) :=
  let price := scanConstant tags mask
  (tags.toList.all (fun c => decide (cap c < 15) && decide (c < 32768)) &&
    decide (price ≤ 6*2^L.count)) &&
    (((below (subtotal L bank tags mask) (6*2^L.count-price+1) ||| exception) &&&
      nativeMask) == nativeMask)

private theorem entries (L : Layout) (tags : Array ℕ) (size : tags.size = 2^L.count) :
    tags.toList.zipIdx = (allWords L).map (fun x => (tags[x.val]!, x.val)) := by
  apply List.ext_getElem
  · simp [allWords, size]
  intro i left right
  have h : i < tags.size := by simpa using left
  simp only [List.getElem_zipIdx, Array.getElem_toList, allWords, List.getElem_map,
    List.getElem_finRange, Nat.zero_add]
  change (tags[i]'h, i) = (tags[i]!, i)
  rw [getElem!_pos tags i h]

theorem scan_eq (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) (mask exception : ℕ)
    (size : tags.size = 2^L.count) : scan L bank tags mask exception = check L bank tags mask exception := by
  have price : scanConstant tags mask = constant L tags mask := by
    rw [scanConstant, entries L tags size, List.filter_map, List.map_map]
    rfl
  have values : tags.toList = (allWords L).map (fun x => tags[x.val]!) := by
    rw [← List.zipIdx_map_fst 0 tags.toList, entries L tags size, List.map_map]
    rfl
  unfold scan
  rw [price, values, List.all_map]
  rfl

end Levine.RankThreeSparse
