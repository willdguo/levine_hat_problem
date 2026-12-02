import Levine.TrianglePriceRecord
import Levine.GraphBounds

namespace Levine.Triangle.Price

open Terminal FiniteGame Anchor CutSpace QuotientBridge Certificate Finset
open scoped BigOperators Classical

/-- The loss term is evaluated on the chosen label of the full physical
input. Hats outside the listed graph may affect that choice. -/
theorem RowPrice.of_rows {row : Roster.Record} {G : Graph row} {kind : Limit} {b : Bonus}
    (p : RowPrice G kind b) {n : ℕ} (B₀ : ℝ) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (hrows : GraphRelabel.Bounds B₀ i j f)
    (e : Fin G.n ↪ Fin n) (he : G.placement e i j) :
    (p.m.normalWeight : ℝ) * B₀ +
      ((∑ x : Word n, b.charge (hats (e ∘ G.heads) x) (SevenPhysical.label (f x)) : ℤ) : ℝ) /
        wordCount n ≤ (p.m.normalWeight : ℝ) * ((kind.num : ℝ) / kind.den) := by
  let law := ObservedHats.law e (fun x => SevenPhysical.label (f x))
  let rowValue (t : Terminal.Slot) := expectation (uniform G.n) law (fun x r => (p.m.exterior t x r : ℚ))
  let B := univ.inf' univ_nonempty rowValue
  have hp := p.checked.inequality law B (fun t => inf'_le _ (mem_univ t))
  have hm : p.m.realizes e i j := by
    intro v
    simp only [p.edges]
    exact he v
  obtain ⟨t, _, ht⟩ := exists_mem_eq_inf' univ_nonempty rowValue
  have hB : B = rowValue t := ht
  rw [hB] at hp
  change (p.m.normalWeight : ℚ) * rowValue t +
    expectation (uniform G.n) law
      (fun x r => (b.charge (hats G.heads x) r : ℚ)) ≤
        (p.m.normalWeight : ℚ) * ((kind.num : ℚ) / kind.den) at hp
  let S : ℤ := ∑ v : Point, if member (numbered t).1 v then ∑ x, value i j f x v else 0
  let D : ℤ := ∑ x : Word n, b.charge (hats (e ∘ G.heads) x) (SevenPhysical.label (f x))
  have erow : rowValue t = (S : ℚ) / wordCount n := row_on_physical p.m e i j hm f t
  have efee : expectation (uniform G.n) law (fun x r => (b.charge (hats G.heads x) r : ℚ)) =
      (D : ℚ) / wordCount n := by
    change expectation (fun _ => (wordCount G.n : ℚ)⁻¹)
      (ObservedHats.law e (fun x => SevenPhysical.label (f x))) _ = _
    rw [ObservedHats.expectation_law, ← div_eq_inv_mul, show (D : ℚ) = _ from Int.cast_sum ..]
    rfl
  rw [erow, efee] at hp
  have hp' : (p.m.normalWeight : ℚ) * ((S : ℚ) / wordCount n) + (D : ℚ) / wordCount n ≤
      p.m.normalWeight * ((kind.num : ℚ) / kind.den) := by
    exact hp
  have hreal : (p.m.normalWeight : ℝ) * ((S : ℝ) / wordCount n) + (D : ℝ) / wordCount n ≤
      p.m.normalWeight * ((kind.num : ℝ) / kind.den) := by
    simpa only [Rat.cast_add, Rat.cast_mul, Rat.cast_div, Rat.cast_intCast, Rat.cast_natCast]
      using (Rat.cast_le (K := ℝ)).mpr hp'
  exact (add_le_add_right (mul_le_mul_of_nonneg_left (hrows (numbered t)) (Nat.cast_nonneg _)) _).trans hreal

/-- Use the maximizing anchor to supply the row inequalities in the original coordinates. -/
theorem RowPrice.physical {row : Roster.Record} {G : Graph row} {kind : Limit} {b : Bonus}
    (p : RowPrice G kind b) {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ w : Point, halfRange hn g ((extend T y) w.1) =
      (↑(∑ x, value i j f x w) : ℝ) / (wordCount n : ℝ))
    (e : Fin G.n ↪ Fin n) (he : G.placement e i j) :
    (p.m.normalWeight : ℝ) * exterior (halfRange hn g) T y +
      ((∑ x : Word n, b.charge (hats (e ∘ G.heads) x) (SevenPhysical.label (f x)) : ℤ) : ℝ) /
        wordCount n ≤ (p.m.normalWeight : ℝ) * ((kind.num : ℝ) / kind.den) :=
  p.of_rows _ i j f (GraphRelabel.physical_bounds hn g hT y i j f hr).1 e he

end Levine.Triangle.Price
