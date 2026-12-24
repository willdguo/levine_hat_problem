import Levine.RankThreeSignedFast

/-! As well as folding the translated width tables, fold the checking of
the cut labels. A global reversal preserves each crossing. -/
namespace Levine.RankThreeSigned

open LowSigned GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed
open private paidPairs mirror from Levine.RankThreeSparsePairs
open private folded folded_sound from Levine.RankThreeSignedFast

set_option exponentiation.threshold 4096
set_option maxRecDepth 65536

private theorem cut_mirror (L : Layout) (x : ℕ) :
    L.cutAt (x ^^^ (2^L.count-1)) = L.cutAt x := by
  unfold Layout.cutAt Layout.crossing
  congr 1
  funext u
  simp only [Nat.testBit_xor, Nat.testBit_two_pow_sub_one,
    decide_eq_true (L.hat L.first u).isLt,
    decide_eq_true (L.hat L.second u).isLt]
  cases x.testBit (L.hat L.first u).val <;>
    cases x.testBit (L.hat L.second u).val <;> rfl

private def foldedHalf (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ) : Bool :=
  let xs := tags.toList.zipIdx
  let half := xs.take (xs.length/2)
  (tags.size == 2^L.count && half.all (fun p => (bank p.1).cut == L.cutAt p.2)) &&
    (xs == half ++ half.reverse.map (mirror L)) &&
    ((below (paidPairs L bank half) (6*2^L.count+1) &&& nativeMask) == nativeMask)

private theorem foldedHalf_sound (L : Layout) (bank : ℕ → Profile) (tags : Array ℕ)
    (ok : foldedHalf L bank tags = true) : L.uniformOK bank tags 0 = true := by
  simp only [foldedHalf, Bool.and_eq_true, beq_iff_eq] at ok
  obtain ⟨⟨⟨size,cuts⟩,pairs⟩,paid⟩ := ok
  let half := tags.toList.zipIdx.take (tags.toList.zipIdx.length/2)
  change tags.toList.zipIdx = half ++ half.reverse.map (mirror L) at pairs
  change half.all (fun p => (bank p.1).cut == L.cutAt p.2) = true at cuts
  have full : tags.toList.zipIdx.all (fun p => (bank p.1).cut == L.cutAt p.2) = true := by
    apply List.all_eq_true.mpr
    intro p mem
    rw [pairs, List.mem_append] at mem
    rcases mem with left | right
    · exact List.all_eq_true.mp cuts p left
    · obtain ⟨q, inRev, rfl⟩ := List.mem_map.mp right
      have inHalf : q ∈ half := by simpa using inRev
      simpa only [mirror, cut_mirror] using List.all_eq_true.mp cuts q inHalf
  apply folded_sound
  simp only [folded, Bool.and_eq_true, beq_iff_eq]
  exact ⟨⟨⟨size,full⟩,pairs⟩,paid⟩

def Record.halfFastTest (r : Record) :=
  decide (r.layout.Reads r.stars) && foldedHalf r.layout profileAt r.tags

theorem Record.of_halfFastTest {r : Record} (h : r.halfFastTest = true) : r.test = true := by
  obtain ⟨reads, ok⟩ := Bool.and_eq_true_iff.mp h
  exact Bool.and_eq_true_iff.mpr ⟨reads, foldedHalf_sound _ _ _ ok⟩

end Levine.RankThreeSigned
