import Levine.GraphSpanSearch

/-! Independent subtrees may be checked in separate declarations. A child
includes the chosen star, its updated cut mask, and all preceding choices. -/
namespace Levine.GraphCutSpan

open GraphicMinor.Codes (Code)
open private address from Levine.GraphCutSpan
open private withNat_eq from Levine.GraphSpanSearch

def branch {d : ℕ} (family : ℕ → List ℕ) (tag : ℕ → Code d)
    (accept : ℕ → List ℕ → Bool) (fuel once closed last lower m : ℕ)
    (chosen : List ℕ) (t : ℕ) : Bool :=
  let v := LowStarSearch.pivot closed
  if (t &&& closed) == 0 && (v != last || decide (lower ≤ t)) then
    visit family tag accept fuel (once ^^^ t) (closed ||| (once &&& t)) v t
      (m ||| SpaceCensus.Packed.shift (address (tag t)) m) (t :: chosen)
  else true

theorem visit_of_branches {d : ℕ} (family : ℕ → List ℕ) (tag : ℕ → Code d)
    (accept : ℕ → List ℕ → Bool) (fuel once closed last lower m : ℕ)
    (chosen : List ℕ) (openEdge : closed ≠ 32767)
    (pivotOK : (decide (LowStarSearch.pivot closed < 15) &&
      !closed.testBit (LowStarSearch.pivot closed) &&
      decide ((closed &&& (2^(LowStarSearch.pivot closed)-1)) = 2^(LowStarSearch.pivot closed)-1)) = true)
    (children : ∀ t ∈ family (LowStarSearch.pivot closed),
      branch family tag accept fuel once closed last lower m chosen t = true) :
    visit family tag accept (fuel+1) once closed last lower m chosen = true := by
  rw [visit, if_neg openEdge]
  apply Bool.and_eq_true_iff.mpr
  refine ⟨pivotOK, List.all_eq_true.mpr ?_⟩
  intro t ht
  simpa only [withNat_eq, branch] using children t ht

/-- The first star is always at edge zero. -/
theorem run_of_first {d : ℕ} (family : ℕ → List ℕ) (tag : ℕ → Code d)
    (accept : ℕ → List ℕ → Bool)
    (children : ∀ t ∈ family 0, branch family tag accept 29 0 0 15 0 1 [] t = true) :
    visit family tag accept 30 0 0 15 0 1 [] = true :=
  visit_of_branches family tag accept 29 0 0 15 0 1 [] (by decide) (by decide) children

end Levine.GraphCutSpan
