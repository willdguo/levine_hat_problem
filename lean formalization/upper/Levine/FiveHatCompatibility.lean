import Levine.FiveHatJointPhysical
import Levine.FiveHatOldCoverage

/-! A second merged cyclic seed with the same seven ordered old arrows
has the same fifth physical hat, projected frequencies, and unordered
five-cell refinement as the normalized first seed. -/

namespace Levine.FiveHats.Joint

open FiniteGame Finset
open Distinct (Label)
open scoped BigOperators

/-- The second chart may use any old basis, permutation, reversal and
Walsh shift. The input law may use arbitrary hidden randomness jointly
in the pair of full character frequencies. -/
theorem compatible_merged_seeds (b c : Old.Base) (d : View) (fresh : Bool)
    (hc : d.second = Old.chart c) (hv : Old.Valid (Old.anchor c) d.basis)
    (hp : Function.Bijective d.position) (harrows : Old.SameArrows d (Old.base b))
    (p : Law) (hshared : ∀ x r, p.mass x r ≠ 0 → (Old.base b).old r.1 = d.old r.2)
    (hcuts : ∀ s t, 16/5 ≤ exteriorMean ⟨Old.base b,d,fresh⟩ p s t) :
    (Pair.mk (Old.base b) d fresh).Aligned := by
  obtain ⟨a,hv'⟩ := Old.exists_checked_view b c d fresh hc hv hp harrows
  let k := Old.caseNumber b c a fresh
  have hl : Checked.view (Checked.left k) = Old.base b := Old.case_base b c a fresh
  have hr : Checked.view (Checked.right k) = d := hv'
  have hf : Checked.fresh k = fresh := Old.case_fresh b c a fresh
  have hq : Checked.pair k = ⟨Old.base b,d,fresh⟩ := by simp only [Checked.pair, hl, hr, hf]
  rw [← hq]
  apply aligned_of_shared_law k p
  · simpa only [hq, Pair.sameOld] using hshared
  · simpa only [hq] using hcuts

/-- The selector producing the two reported frequencies is the same
function on all six union coordinates and all hidden input hats. -/
theorem compatible_physical_seeds {H L : Type*} [Fintype H] [Nonempty H]
    (b c : Old.Base) (d : View) (fresh : Bool)
    (hc : d.second = Old.chart c) (hv : Old.Valid (Old.anchor c) d.basis)
    (hp : Function.Bijective d.position) (harrows : Old.SameArrows d (Old.base b))
    (choose : Word 6 → H → L) (left right : L → Label)
    (hshared : ∀ l, (Old.base b).old (left l) = d.old (right l))
    (hcuts : ∀ (s : Bool) t, (16/5 : ℚ) ≤ ∑ x : Word 6, uniform x * ∑ h : H,
      (Fintype.card H : ℚ)⁻¹ * (if s then (d.score fresh t x (right (choose x h)) : ℚ)
        else ((Old.base b).score false t x (left (choose x h)) : ℚ))) :
    (Pair.mk (Old.base b) d fresh).Aligned := by
  obtain ⟨a,hv'⟩ := Old.exists_checked_view b c d fresh hc hv hp harrows
  let k := Old.caseNumber b c a fresh
  have hl : Checked.view (Checked.left k) = Old.base b := Old.case_base b c a fresh
  have hr : Checked.view (Checked.right k) = d := hv'
  have hf : Checked.fresh k = fresh := Old.case_fresh b c a fresh
  have hq : Checked.pair k = ⟨Old.base b,d,fresh⟩ := by simp only [Checked.pair, hl, hr, hf]
  rw [← hq]
  apply physical_alignment k choose left right
  · simpa only [hq, Pair.sameOld] using hshared
  · simpa only [hq, hf] using hcuts

end Levine.FiveHats.Joint
