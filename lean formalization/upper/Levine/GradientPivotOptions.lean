import Levine.GradientOrientation
import Levine.GradientPrefix

/-! For a fixed binary cut, inactive pivot signs do not contribute.
Negating the remaining signs negates every edge and preserves the
spread. The native list therefore needs only subsets of the active
pivots with one distinguished pivot omitted. -/

namespace Levine.GradientPivotOptions

open Anchor CutSpace FiniteGame GradientScreen GradientOrientation GradientSwitch GradientTransport
open QuotientBridge WeightedCuts Finset
open scoped BigOperators Classical

theorem agree_active {m : ℕ} (B : GradientScreen.Basis m) (c : Point → Bool) (a b : Fin m → Bool)
    (same : ∀ t, c (B.pivot t) = true → a t = b t) : B.gradient c a = B.gradient c b := by
  funext v
  apply sum_congr rfl
  intro t _
  by_cases active : c (B.pivot t) = true
  · rw [same t active]
  · simp [active]

theorem flip {m : ℕ} (B : GradientScreen.Basis m) (c : Point → Bool) (a : Fin m → Bool) :
    B.gradient c (fun t => !a t) = -(B.gradient c a) := by
  funext v
  simp only [GradientScreen.Basis.gradient, Pi.neg_apply, ← sum_neg_distrib]
  apply sum_congr rfl
  intro t _
  exact (show ∀ x y : Bool, ∀ k : ℤ, k * (if x then (if !y then 1 else -1) else 0) =
    -(k * (if x then (if y then 1 else -1) else 0)) from by
      intro x y k; cases x <;> cases y <;> simp) _ _ _

def normalized {m : ℕ} (B : GradientScreen.Basis m) (c : Point → Bool) (first : Option (Fin m))
    (r : Fin m → Bool) := (∀ t, c (B.pivot t)=false → r t=true) ∧ ∀ t ∈ first, r t=true

/-- Any pivot sign vector can be chosen to have positive signs at all
inactive pivots and at one distinguished pivot. Its edge gradients are
then the original gradients or their simultaneous negatives. -/
theorem normalize {m : ℕ} (B : GradientScreen.Basis m) (c : Point → Bool) (first : Option (Fin m))
    (r : Fin m → Bool) : ∃ s, normalized B c first s ∧
      (B.gradient c s = B.gradient c r ∨ B.gradient c s = -(B.gradient c r)) := by
  let fill (u : Fin m → Bool) (t : Fin m) := if c (B.pivot t) then u t else true
  have off (u : Fin m → Bool) (t : Fin m) (ht : c (B.pivot t)=false) : fill u t=true := by simp [fill, ht]
  have filled (u : Fin m → Bool) : B.gradient c (fill u) = B.gradient c u :=
    agree_active B c _ _ fun t ht => by simp [fill, ht]
  cases first with
  | none => exact ⟨fill r, ⟨off r, by simp⟩, Or.inl (filled r)⟩
  | some a =>
    by_cases ok : fill r a=true
    · exact ⟨fill r, ⟨off r, by simpa using ok⟩, Or.inl (filled r)⟩
    · let u := fun t => !r t
      have hu : fill u a=true := by cases hc : c (B.pivot a) <;> cases hr : r a <;> simp_all [fill, u]
      exact ⟨fill u, ⟨off u, by simpa using hu⟩, Or.inr ((filled u).trans (flip B c r))⟩

private theorem neg_support (c : Point → Bool) (g : Point → ℤ) : correctSupport c (-g) ↔ correctSupport c g := by
  have e : act (fun _ => 1) g = -g := by funext v; simp [act, character]
  rw [← e, support_act]

/-- A physical cut always supplies a normalized trinary reconstruction.
Consequently an empty list of allowed signs for even one cut excludes
the proposed physical space, independently of the column orientation. -/
theorem every_cut_has_option {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0)
    {I : Type*} (q : I → GraphicGradient.Cycle (fun t => (b t).val)) (full : GraphicGradient.Spans q)
    (B : Fin m → Point → ℤ) (support : ∀ t v, |B t v| = GradientBasis.level ((b t).val v))
    (tests : ∀ h, (q h).product B = (-1)^(q h).size) (o : Point → Bit)
    (cut : LinearMap.range (cutMap i j)) (first : Option (Fin m)) :
    ∃ r, normalized (oriented piv B o) (bits cut.val) first r ∧
      correctSupport (bits cut.val) ((oriented piv B o).gradient (bits cut.val) r) := by
  obtain ⟨A, s, a, physicalRows, switched⟩ := GraphicGradient.transport i j piv b sys q full B support tests
  obtain ⟨x, hx⟩ := cut.property
  let w := physicalWord n x
  have hc : active i j w = bits cut.val := (bits_cutMap i j x).symm.trans (congrArg bits hx)
  let r (t : Fin m) := w (i (piv t))
  have trueG := (basis piv A).true_gradient i j (represents i j piv _ A physicalRows) w
  change (basis piv A).gradient (active i j w) r = GradientScreen.physical i j w at trueG
  have actual : correctSupport (active i j w) (GradientScreen.physical i j w) := by
    intro v
    exact (by decide : ∀ p q : Bool, if p != q then indicator p - indicator q = 1 ∨ indicator p - indicator q = -1
      else indicator p - indicator q = 0) _ _
  let r' (t : Fin m) := change (s t) (r t)
  have moved := gradient_change piv A B s a switched (active i j w) r
  rw [hc] at moved trueG actual
  have valid : correctSupport (bits cut.val) ((oriented piv B a).gradient (bits cut.val) r') := by
    change correctSupport _ ((oriented piv B a).gradient _ (fun t => change (s t) (r t)))
    rw [← moved, trueG]
    exact actual
  have e : o = a + (a+o) := by
    funext v
    exact (by decide : ∀ x y : Bit, y=x+(x+y)) (a v) (o v)
  have orientedValid : correctSupport (bits cut.val) ((oriented piv B o).gradient (bits cut.val) r') := by
    rw [e, gradient_add, support_act]
    exact valid
  obtain ⟨u, norm, same | opposite⟩ := normalize (oriented piv B o) (bits cut.val) first r'
  · exact ⟨u, norm, by rw [same]; exact orientedValid⟩
  · exact ⟨u, norm, by rw [opposite, neg_support]; exact orientedValid⟩

/-- Any nonnegative bound on the normalized trinary reconstructions is
an upper bound for the full cap, including inactive or degenerate cuts. -/
theorem cap_le_normalized {m : ℕ} (B : GradientScreen.Basis m) (w : Point → ℕ) (c : Point → Bool)
    (first : Option (Fin m)) (bound : ℤ) (pos : 0 ≤ bound)
    (price : ∀ r, normalized B c first r → correctSupport c (B.gradient c r) → spread w (B.gradient c r) ≤ bound) :
    B.cap w c ≤ bound := by
  apply Finset.sup'_le
  intro r _
  by_cases valid : correctSupport c (B.gradient c r)
  · rw [if_pos valid]
    obtain ⟨s, normalized, same | opposite⟩ := normalize B c first r
    · have adapted : correctSupport c (B.gradient c s) := by rw [same]; exact valid
      have upper := price s normalized adapted
      rwa [same] at upper
    · have adapted : correctSupport c (B.gradient c s) := by rw [opposite, neg_support]; exact valid
      have upper := price s normalized adapted
      rwa [opposite, negative_spread] at upper
  · rw [if_neg valid]
    exact pos

theorem physical_sum {n : ℕ} (i j : Point → Fin n) (f : (Point → Bit) → ℤ) :
    QuotientBridge.rangeSum (cutMap i j) f = ∑ x : LinearMap.range (cutMap i j), f x.val := by
  unfold QuotientBridge.rangeSum
  apply Finset.sum_congr _ (fun _ _ => rfl)
  exact congrArg (fun T : Fintype (LinearMap.range (cutMap i j)) => @Finset.univ _ T) (Subsingleton.elim _ _)

/-- If every one of the native orientations fails a weighted test on
a prefix of the cuts, the realized physical graph cannot be high. The
uninspected cuts may all use their unsigned bounds. -/
theorem rejects_native_prefix {n m : ℕ} (i j : Point → Fin n) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t a, (b t).val (piv a) = if t = a then 1 else 0)
    {I : Type*} (q : I → GraphicGradient.Cycle (fun t => (b t).val)) (full : GraphicGradient.Spans q)
    (B : Fin m → Point → ℤ) (support : ∀ t v, |B t v| = GradientBasis.level ((b t).val v))
    (tests : ∀ h, (q h).product B = (-1)^(q h).size)
    (w : Fin 1024 → Point → ℕ) (pos : ∀ z, ∃ t, 0 < w z t)
    (initial : Fin 1024 → Finset (LinearMap.range (cutMap i j)))
    (reject : ∀ z, 5*(∑ c : LinearMap.range (cutMap i j), if c ∈ initial z then
          (oriented piv B (CensusOrientation.bitRepresentative z)).cap (w z) (bits c.val)
        else unsigned (w z) (bits c.val)) ≤ 16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, (w z t : ℤ)))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  intro high
  obtain ⟨z, needed⟩ := high_requires_native i j piv b sys q full B support tests
  have strict := needed (w z) (pos z) f high
  apply (not_lt_of_ge (reject z)) (strict.trans_le ?_)
  apply mul_le_mul_of_nonneg_left _ (by decide)
  rw [physical_sum]
  apply sum_le_sum
  intro c _
  split_ifs
  · exact le_rfl
  · exact GradientScreen.Basis.cap_le_unsigned _ _ _

end Levine.GradientPivotOptions
