import Levine.GraphicGradient
import Levine.CensusOrientationInterface

/-! A formal character permutes the sixteen labels in the signed cut
score. Global reversal exchanges the two endpoints of its range. These
operations preserve the cap for each cut, so the same 1,024 native
representatives suffice for all choices of weights. A sign flip on a
whole connected block of the coefficient support can also be absorbed
by the pivot signs. -/

namespace Levine.GradientOrientation

open Anchor CutSpace Finset GradientScreen GradientSwitch GradientTransport QuotientBridge WeightedCuts
open scoped BigOperators Classical

set_option maxHeartbeats 1200000

def act (p : Point → Bit) (g : Point → ℤ) (v : Point) : ℤ := character (p v) * g v

def phase (t : Four) (d : Bit) (v : Point) : Bit := dot t v.val + d

private theorem twice (p : Point → Bit) (g : Point → ℤ) : act p (act p g) = g := by
  funext v
  have sq := (by decide : ∀ a : Bit, character a * character a = 1) (p v)
  simp only [act, ← mul_assoc, sq, one_mul]

private theorem spread_le (w : Point → ℕ) (g h : Point → ℤ)
    (agree : ∀ a b, ∃ c d, GradientScreen.hits w g a - GradientScreen.hits w g b = GradientScreen.hits w h c - GradientScreen.hits w h d) : spread w g ≤ spread w h := by
  obtain ⟨a, _, ha⟩ := exists_mem_eq_sup' univ_nonempty (GradientScreen.hits w g)
  obtain ⟨b, _, hb⟩ := exists_mem_eq_inf' univ_nonempty (GradientScreen.hits w g)
  obtain ⟨c, d, eq⟩ := agree a b
  rw [spread, ha, hb, eq]
  exact sub_le_sub (le_sup' (f := GradientScreen.hits w h) (mem_univ c)) (inf'_le (GradientScreen.hits w h) (mem_univ d))

private theorem hit_character (p q : Bit) (z : ℤ) :
    positive (character p * z) (decide (q≠0)) = positive z (decide (q+p≠0)) := by
  fin_cases p <;> fin_cases q <;> simp [character, positive, neg_eq_iff_eq_neg, show (1 : Bit)+1 = 0 by decide]

private theorem hits_character (w : Point → ℕ) (g : Point → ℤ) (t a : Four) :
    GradientScreen.hits w (act (fun v => dot t v.val) g) a = GradientScreen.hits w g (a+t) := by
  unfold GradientScreen.hits
  apply sum_congr rfl
  intro v _
  simp only [act, member, dot_add, hit_character]

private theorem character_spread (w : Point → ℕ) (g : Point → ℤ) (t : Four) :
    spread w (act (fun v => dot t v.val) g) = spread w g := by
  have le (h : Point → ℤ) : spread w (act (fun v => dot t v.val) h) ≤ spread w h := by
    apply spread_le
    exact fun a b => ⟨a+t, b+t, by rw [hits_character, hits_character]⟩
  exact le_antisymm (le g) (by simpa only [twice] using le (act (fun v => dot t v.val) g))

private def occupancy (z : ℤ) : ℤ := if z=1 ∨ z= -1 then 1 else 0

private theorem hit_negative (z : ℤ) (p : Bool) : positive (-z) p = occupancy z - positive z p := by
  by_cases a : z=1
  · subst z
    cases p <;> decide
  by_cases b : z= -1
  · subst z
    cases p <;> decide
  cases p <;> simp [occupancy, positive, a, b, neg_eq_iff_eq_neg]

private theorem hits_negative (w : Point → ℕ) (g : Point → ℤ) (t : Four) :
    GradientScreen.hits w (-g) t = (∑ v, edgeWeight w v * occupancy (g v)) - GradientScreen.hits w g t := by
  simp only [GradientScreen.hits, Pi.neg_apply, hit_negative, mul_sub, sum_sub_distrib]

theorem negative_spread (w : Point → ℕ) (g : Point → ℤ) : spread w (-g) = spread w g := by
  have le (h : Point → ℤ) : spread w (-h) ≤ spread w h := by
    apply spread_le
    intro a b
    exact ⟨b, a, by rw [hits_negative, hits_negative]; ring⟩
  exact le_antisymm (le g) (by simpa only [neg_neg] using le (-g))

theorem affine_spread (w : Point → ℕ) (g : Point → ℤ) (t : Four) (d : Bit) :
    spread w (act (phase t d) g) = spread w g := by
  rcases (by decide : ∀ d : Bit, d=0 ∨ d=1) d with rfl | rfl
  · have eq : phase t 0 = fun v => dot t v.val := funext fun _ => add_zero _
    rw [eq, character_spread]
  · have eq : act (phase t 1) g = -act (fun v => dot t v.val) g := by
      funext v
      change character (dot t v.val + 1) * g v = -(character (dot t v.val) * g v)
      rw [character_add, show character (1 : Bit) = -1 by decide]
      ring
    rw [eq, negative_spread, character_spread]

theorem support_act (c : Point → Bool) (p : Point → Bit) (g : Point → ℤ) :
    correctSupport c (act p g) ↔ correctSupport c g := by
  have one (h : Point → ℤ) (ok : correctSupport c h) : correctSupport c (act p h) := by
    intro v
    have hv := ok v
    rcases (by decide : ∀ a : Bit, a=0 ∨ a=1) (p v) with hz | hn
    · simpa [act, hz, character] using hv
    · cases e : c v <;> simp only [e, Bool.false_eq_true, if_false, if_true] at hv ⊢
      · simp [act, hn, character, hv]
      · rcases hv with hv | hv <;> simp [act, hn, character, hv]
  exact ⟨fun h => by simpa only [twice] using one (act p g) h, one g⟩

theorem gradient_add {m : ℕ} (piv : Fin m → Point) (B : Fin m → Point → ℤ)
    (o p : Point → Bit) (c : Point → Bool) (r : Fin m → Bool) :
    (oriented piv B (o+p)).gradient c r = act p ((oriented piv B o).gradient c r) := by
  funext v
  unfold GradientScreen.Basis.gradient act
  rw [mul_sum]
  apply sum_congr rfl
  intro t _
  change (B t v * character (o v+p v)) * _ = character (p v) * ((B t v * character (o v)) * _)
  rw [character_add]
  simp only [oriented, basis]
  ring

theorem affine_cap {m : ℕ} (piv : Fin m → Point) (B : Fin m → Point → ℤ)
    (o : Point → Bit) (t : Four) (d : Bit) (w : Point → ℕ) (c : Point → Bool) :
    (oriented piv B (o+phase t d)).cap w c = (oriented piv B o).cap w c := by
  unfold GradientScreen.Basis.cap
  simp only [gradient_add, support_act, affine_spread]

/-- A common reference orientation for all weights can be chosen from
the 1,024 numerical representatives used by the native verifier. -/
theorem finite_orientation {m : ℕ} (piv : Fin m → Point) (B : Fin m → Point → ℤ) (o : Point → Bit) :
    ∃ z : Fin 1024, ∀ w c, (oriented piv B (CensusOrientation.bitRepresentative z)).cap w c =
      (oriented piv B o).cap w c := by
  obtain ⟨z, t, d, eq⟩ := CensusOrientation.bits_cover o
  have he : CensusOrientation.bitRepresentative z = o+phase t d := funext eq
  exact ⟨z, fun w c => by rw [he, affine_cap]⟩

/-- Off the active cut, a valid gradient is zero, so an arbitrary change
of signs there preserves the gradient itself. -/
theorem inactive_act (c : Point → Bool) (p : Point → Bit) (g : Point → ℤ)
    (valid : correctSupport c g) (fixed : ∀ v, c v = true → p v = 0) : act p g = g := by
  funext v
  cases e : c v with
  | false =>
    have hz : g v = 0 := by simpa [e] using valid v
    simp [act, hz]
  | true => simp [act, fixed v e, character]

theorem inactive_cap {m : ℕ} (piv : Fin m → Point) (B : Fin m → Point → ℤ) (o p : Point → Bit)
    (c : Point → Bool) (fixed : ∀ v, c v = true → p v = 0) (w : Point → ℕ) :
    (oriented piv B (o+p)).cap w c = (oriented piv B o).cap w c := by
  unfold GradientScreen.Basis.cap
  congr 1
  funext r
  simp only [gradient_add, support_act]
  split_ifs with ok
  · rw [inactive_act c p _ ok fixed]
  · rfl

/-- A physical reference matrix with a verified cycle certificate has
one numerical orientation above threshold for every exterior price. -/
theorem high_requires_native {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0)
    {I : Type*} (q : I → GraphicGradient.Cycle (fun t => (b t).val)) (full : GraphicGradient.Spans q)
    (B : Fin m → Point → ℤ) (support : ∀ t v, |B t v| = GradientBasis.level ((b t).val v))
    (tests : ∀ h, (q h).product B = (-1)^(q h).size) :
    ∃ z : Fin 1024, ∀ (w : Point → ℕ), (∃ t, 0<w t) →
      ∀ f : FiniteGame.Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f →
        16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w t : ℤ)) <
          5*rangeSum (cutMap i j) (fun c => (oriented piv B (CensusOrientation.bitRepresentative z)).cap w (bits c)) := by
  obtain ⟨o, high⟩ := GraphicGradient.high_requires_orientation i j piv b sys q full B support tests
  obtain ⟨z, eq⟩ := finite_orientation piv B o
  refine ⟨z, fun w pos f hh => ?_⟩
  simpa only [eq] using high w pos f hh

/-- Flipping every column in any collection of connected blocks gives
another orientation with the same cap. It suffices that the proposed
flip is constant across each supported row. -/
theorem block_cap {m : ℕ} (piv : Fin m → Point) (B : Fin m → Point → ℤ)
    (o o' : Point → Bit) (s : Fin m → Bit) (block : ∀ t v, B t v ≠ 0 → o' v = o v + s t)
    (w : Point → ℕ) (c : Point → Bool) : (oriented piv B o').cap w c = (oriented piv B o).cap w c := by
  have le (a b : Point → Bit) (h : ∀ t v, B t v ≠ 0 → a v = b v + s t) :
      (oriented piv B a).cap w c ≤ (oriented piv B b).cap w c := by
    apply GradientTransport.cap_le piv (fun t v => B t v * character (a v)) B s b _ w c
    intro t v
    change B t v * character (a v) = _
    by_cases z : B t v = 0
    · simp [z]
    · rw [h t v z, character_add]
      ring
  apply le_antisymm (le o' o block)
  apply le o o'
  intro t v hv
  rw [block t v hv]
  exact (by decide : ∀ x y : Bit, x=x+y+y) _ _

end Levine.GradientOrientation
