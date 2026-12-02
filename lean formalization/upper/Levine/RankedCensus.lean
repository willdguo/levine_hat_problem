import Levine.VisibleCensus

/-! Restricting to the hats incident to the fifteen edges preserves
the physical cut space and bipartiteness. The finite certificate can
therefore impose the same rank and odd-cycle tests as the manuscript. -/

namespace Levine.VisibleCensus

open Anchor CutSpace FiniteGame QuotientBridge Certificate
open scoped BigOperators Classical

theorem range_embed {m n : ℕ} (e : Fin m ↪ Fin n) (i j : Point → Fin m) :
    LinearMap.range (projected (e ∘ i) (e ∘ j)) = LinearMap.range (projected i j) := by
  ext z
  constructor
  · rintro ⟨x,rfl⟩
    exact ⟨x ∘ e,rfl⟩
  · rintro ⟨x,rfl⟩
    let y := Function.extend e x (fun _ => 0)
    refine ⟨y,?_⟩
    change projected i j (y ∘ e) = projected i j x
    exact congrArg _ (funext (fun t => e.injective.extend_apply x (fun _ => 0) t))

def RankedGraphCheck : Prop := ∀ m, m≤30 → ∀ d : Levine.Catalogue.Diagram m,
  (¬∃ side : Fin m → Bool, ∀ v, side (d.first v)≠side (d.second v)) →
  let r := Module.finrank Bit (LinearMap.range (projected d.first d.second))
  2≤r → r≤8 → Listed d.first d.second ∨ ∃ w : Point → ℕ, priceCheck d w

theorem terminalCoverage_of_ranked (checked : RankedGraphCheck) : Classification.TerminalCoverage := by
  intro n i j f dist odd
  dsimp only
  intro lo hi high
  obtain ⟨m,d,e,p,size,ends,rows⟩ := Levine.Catalogue.finite_model i j dist f
  have xeq : e ∘ d.first=i := funext fun v => (ends v).1
  have yeq : e ∘ d.second=j := funext fun v => (ends v).2
  have nodiv : ¬∃ side : Fin m → Bool, ∀ v, side (d.first v)≠side (d.second v) := by
    rintro ⟨side,colors⟩
    apply odd
    refine ⟨Function.extend e side (fun _ => false),fun v => ?_⟩
    rw [← (ends v).1,← (ends v).2,e.injective.extend_apply,e.injective.extend_apply]
    exact colors v
  have same := range_embed e d.first d.second
  rw [xeq,yeq] at same
  rw [same] at lo hi
  rcases checked m size d nodiv lo hi with listed | ⟨w,hw⟩
  · have h := listed_embed e listed
    rwa [xeq,yeq] at h
  · exfalso
    apply price_excludes d w hw p
    intro t
    rw [rows t]
    apply (lt_div_iff₀ (show (0:ℚ)<wordCount n from Nat.cast_pos.mpr Fintype.card_pos)).mpr
    let z : ℤ := ∑ v, if member t.val v then ∑ x, value i j f x v else 0
    have hh : (16:ℚ)*wordCount n < 5*(z:ℚ) := by exact_mod_cast high t
    change 16/5*(wordCount n : ℚ) < (z : ℚ)
    linarith

end Levine.VisibleCensus
