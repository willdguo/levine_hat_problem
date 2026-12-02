import Levine.Classification
import Levine.Catalogue

/-! A sufficient form of the census check that uses only the endpoints
of fifteen edges. Each discarded graph carries a finite list of exterior
weights. The bound then applies to every rule on any number of extra hats. -/

namespace Levine.VisibleCensus

open FiniteGame Anchor CutSpace Certificate Finset
open scoped BigOperators

def support {m : ℕ} (d : Levine.Catalogue.Diagram m) (w : Point → ℕ) (x : Word m) : ℚ :=
  univ.sup' univ_nonempty (fun r : Four => ∑ t, (w t : ℚ) * Levine.Catalogue.row d t x r)

def priceCheck {m : ℕ} (d : Levine.Catalogue.Diagram m) (w : Point → ℕ) : Prop :=
  0 < ∑ t, w t ∧
    5 * (∑ x, support d w x) ≤ 16 * (wordCount m : ℚ) * (∑ t, (w t : ℚ))

theorem price_excludes {m : ℕ} (d : Levine.Catalogue.Diagram m) (w : Point → ℕ) (check : priceCheck d w)
    (p : Decoder (Word m) Four ℚ) :
    ¬∀ t, 16/5 < expectation (fun _ => (wordCount m : ℚ)⁻¹) p (Levine.Catalogue.row d t) := by
  intro allHigh
  let val (t : Point) := expectation (fun _ => (wordCount m : ℚ)⁻¹) p (Levine.Catalogue.row d t)
  let B := univ.inf' univ_nonempty val
  obtain ⟨t,_,ht⟩ := exists_mem_eq_inf' univ_nonempty val
  have high : 16/5 < B := (show B = val t from ht) ▸ allHigh t
  have weights : 0 < ∑ t, (w t : ℚ) := by exact_mod_cast check.1
  have total := weighted_exterior_le (fun _ : Word m => (wordCount m : ℚ)⁻¹)
    (fun _ => by positivity) p (fun t => (w t : ℚ)) (fun _ => Nat.cast_nonneg _)
    (Levine.Catalogue.row d) B (fun t => inf'_le _ (mem_univ t)) (support d w)
    (fun _ _ => (0:ℚ)) (by
      intro x r
      rw [add_zero]
      exact le_sup' (fun a : Four => ∑ t, (w t : ℚ) * Levine.Catalogue.row d t x a) (mem_univ r))
  have z : expectation (fun _ : Word m => (wordCount m : ℚ)⁻¹) p (fun _ _ => 0) = 0 := by
    simp [expectation]
  rw [z,add_zero,←Finset.mul_sum,←div_eq_inv_mul] at total
  have N : (0:ℚ)<wordCount m := Nat.cast_pos.mpr Fintype.card_pos
  have ceiling : (∑ x, support d w x) / wordCount m ≤ (∑ t, (w t:ℚ)) * (16/5) := by
    apply (div_le_iff₀ N).mpr
    linarith only [check.2,show (16:ℚ)*wordCount m*(∑ t, (w t:ℚ)) =
      5*((∑ t, (w t:ℚ))*(16/5)*(wordCount m)) from by ring]
  exact (not_lt_of_ge (total.trans ceiling)) (mul_lt_mul_of_pos_left high weights)

def Listed {m : ℕ} (i j : Point → Fin m) : Prop :=
  ∃ s ∈ Terminal.Catalogue.published, ∃ c : GraphRelabel.Change, s.Realizes (c.head i j) (c.head j i)

/-- For each directed fifteen-edge graph on at most thirty vertices,
provide its listed realization or nonnegative integer normal weights
passing the displayed support inequality. -/
def FiniteGraphCheck : Prop := ∀ m, m≤30 → ∀ d : Levine.Catalogue.Diagram m,
  Listed d.first d.second ∨ ∃ w : Point → ℕ, priceCheck d w

theorem listed_embed {m n : ℕ} (e : Fin m ↪ Fin n) {i j : Point → Fin m} (h : Listed i j) :
    Listed (e ∘ i) (e ∘ j) := by
  obtain ⟨s,hs,c,h⟩ := h
  obtain ⟨place,hi,hends⟩ := h
  refine ⟨s,hs,c,e ∘ place,fun _ ha _ hb eq => hi ha hb (e.injective eq),fun v => ?_⟩
  rw [←List.map_map,hends]
  cases b : c.swap (QuotientBridge.numbered v) <;> simp [GraphRelabel.Change.head,b]

theorem terminalCoverage_of_visible (checked : FiniteGraphCheck) : Classification.TerminalCoverage := by
  intro n i j f dist _
  dsimp only
  intro _ _ high
  obtain ⟨m,d,e,p,size,ends,rows⟩ := Levine.Catalogue.finite_model i j dist f
  rcases checked m size d with listed | ⟨w,hw⟩
  · have hi : e ∘ d.first=i := funext fun v => (ends v).1
    have hj : e ∘ d.second=j := funext fun v => (ends v).2
    have h := listed_embed e listed
    rw [hi,hj] at h
    exact h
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
