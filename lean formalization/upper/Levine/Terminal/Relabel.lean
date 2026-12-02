import Levine.Terminal.Signature
import Levine.GraphRelabel

namespace Levine.Terminal

open Anchor CutSpace QuotientBridge Certificate FiniteGame Finset
open scoped BigOperators Classical

/-- A priced signed diagram rules out a uniformly high set of exterior
rows in any choice of formal coordinates. -/
theorem Verified.not_high {n : ℕ} (v : Verified) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (hs : v.signature.Realizes i j) :
    ¬GraphRelabel.High i j f := by
  intro hh
  obtain ⟨e, he⟩ := v.placement hs
  let p := ObservedHats.law e (fun x => SevenPhysical.label (f x))
  let row := fun t => expectation (fun _ => (wordCount v.hats : ℚ)⁻¹) p
    (fun x r => (v.model.exterior t x r : ℚ))
  let B := univ.inf' univ_nonempty row
  have hp := v.excludes p B (fun t => inf'_le _ (mem_univ t))
  obtain ⟨t, _, heq⟩ := exists_mem_eq_inf' univ_nonempty row
  have ht : B = row t := heq
  rw [ht] at hp
  change expectation _ _ _ ≤ _ at hp
  rw [row_on_physical v.model e i j he f t] at hp
  have hu := (div_le_iff₀ (show (0 : ℚ) < wordCount n from Nat.cast_pos.mpr Fintype.card_pos)).mp hp
  let S : ℤ := ∑ u, if member (numbered t).1 u then ∑ x, value i j f x u else 0
  have hg : (16 : ℚ) * wordCount n < 5 * (S : ℚ) := by exact_mod_cast hh (numbered t)
  change (S : ℚ) ≤ _ at hu
  linarith

theorem Verified.not_high_after_change {n : ℕ} (v : Verified) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (c : GraphRelabel.Change)
    (hs : v.signature.Realizes (c.head i j) (c.head j i)) : ¬GraphRelabel.High i j f :=
  fun h => v.not_high _ _ (c.selector f) hs (GraphRelabel.high_change c i j f h)

end Levine.Terminal
