import Levine.Finite
import Mathlib.Probability.ProductMeasure
import Mathlib.Probability.Distributions.Uniform
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-!
# The measurable two-player game

The coordinates of each stack are independent fair bits. Each player
sees the other stack and chooses a natural-number index on their own
stack. We use almost-everywhere measurability so that changing a rule
on a null set is allowed.

To pass from finite games to the infinite game, count wins for which
both chosen indices are less than n. Freeze the two tails and flip
the first n bits of each stack by independent masks. The masks run
through every possible pair of prefixes once. For each pair of frozen
tails, the truncated rules give two finite strategies. Every fixed
mask preserves the product measure. Integrating the finite count and
then taking the increasing union over n proves the reduction.
-/

namespace Levine

open MeasureTheory ProbabilityTheory FiniteGame
open scoped ENNReal BigOperators Classical

abbrev Stack := ℕ → Bool
abbrev Rule := Stack → ℕ

noncomputable abbrev fairBit : Measure Bool := (PMF.uniformOfFintype Bool).toMeasure
noncomputable abbrev stackLaw : Measure Stack := Measure.infinitePi (fun _ : ℕ => fairBit)
noncomputable abbrev pairLaw : Measure (Stack × Stack) := stackLaw.prod stackLaw

/-- Alice's rule f sees the second stack and chooses on the first. Bob's rule
g sees the first and chooses on the second. White is represented by true. -/
def winningEvent (f g : Rule) : Set (Stack × Stack) :=
  {xy | xy.1 (f xy.2) = true ∧ xy.2 (g xy.1) = true}

noncomputable def winProbability (f g : Rule) : ℝ := pairLaw.real (winningEvent f g)

/-- The unrestricted upper bound, including completed-measurable strategies. -/
def UnrestrictedUpperBound : Prop :=
  ∀ f g : Rule, AEMeasurable f stackLaw → AEMeasurable g stackLaw →
    winProbability f g ≤ 7 / 20

/-- The corresponding uniform integer count in every nonempty finite game. -/
def FiniteUpperBound : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ f g : Strategy n,
    20 * winningCount f g ≤ 7 * Fintype.card (Word n) ^ 2

private theorem measurable_select :
    Measurable (fun p : Stack × ℕ => p.1 p.2) :=
  measurable_from_prod_countable_left (fun i => measurable_pi_apply i)

theorem measurableSet_winningEvent {f g : Rule} (hf : Measurable f) (hg : Measurable g) :
    MeasurableSet (winningEvent f g) := by
  have hx := measurable_select.comp (measurable_fst.prodMk (hf.comp measurable_snd))
  have hy := measurable_select.comp (measurable_snd.prodMk (hg.comp measurable_fst))
  exact (hx (measurableSet_singleton true)).inter (hy (measurableSet_singleton true))

private def clippedWins (n : ℕ) (f g : Rule) : Set (Stack × Stack) :=
  {xy | xy ∈ winningEvent f g ∧ f xy.2 < n ∧ g xy.1 < n}

private theorem measurableSet_clippedWins (n : ℕ) {f g : Rule}
    (hf : Measurable f) (hg : Measurable g) : MeasurableSet (clippedWins n f g) := by
  exact (measurableSet_winningEvent hf hg).inter
    ((measurableSet_lt (hf.comp measurable_snd) measurable_const).inter
      (measurableSet_lt (hg.comp measurable_fst) measurable_const))

private def bitFlip (b : Bool) : Bool ≃ Bool where
  toFun t := Bool.xor t b
  invFun t := Bool.xor t b
  left_inv t := by cases b <;> cases t <;> rfl
  right_inv t := by cases b <;> cases t <;> rfl

private theorem fairBit_map_equiv (e : Bool ≃ Bool) : fairBit.map e = fairBit := by
  classical
  ext1 s hs
  rw [Measure.map_apply (measurable_of_countable e) hs]
  rw [PMF.toMeasure_uniformOfFintype_apply _ ((measurable_of_countable e) hs),
    PMF.toMeasure_uniformOfFintype_apply _ hs]
  have hc : Fintype.card ↥(e ⁻¹' s) = Fintype.card ↥s :=
    Fintype.card_congr (e.subtypeEquivOfSubtype (p := fun t => t ∈ s))
  exact congrArg (fun k : ℕ => (k : ℝ≥0∞) / Fintype.card Bool) hc

private def coordFlip {n : ℕ} (u : Word n) (i : ℕ) : Bool ≃ Bool :=
  if h : i < n then bitFlip (u ⟨i, h⟩) else Equiv.refl Bool

private def flipStack {n : ℕ} (u : Word n) (x : Stack) : Stack :=
  fun i => coordFlip u i (x i)

private theorem flipStack_preserving {n : ℕ} (u : Word n) :
    MeasurePreserving (flipStack u) stackLaw stackLaw := by
  have hm (i : ℕ) : Measurable (coordFlip u i) := measurable_of_countable _
  refine ⟨measurable_pi_lambda _ fun i => (hm i).comp (measurable_pi_apply i), ?_⟩
  change (Measure.infinitePi (fun _ : ℕ => fairBit)).map
    (fun x i => coordFlip u i (x i)) = stackLaw
  rw [Measure.infinitePi_map_pi _ hm]
  congr 1
  funext i
  exact fairBit_map_equiv _

private abbrev MaskPair (n : ℕ) := Word n × Word n

private def flipPair {n : ℕ} (m : MaskPair n) : Stack × Stack → Stack × Stack :=
  Prod.map (flipStack m.1) (flipStack m.2)

private theorem flipPair_preserving {n : ℕ} (m : MaskPair n) :
    MeasurePreserving (flipPair m) pairLaw pairLaw :=
  (flipStack_preserving m.1).prod (flipStack_preserving m.2)

private def withPrefix {n : ℕ} (x : Stack) (w : Word n) : Stack :=
  fun i => if h : i < n then w ⟨i, h⟩ else x i

private def maskToPrefix (n : ℕ) (x : Stack) : Word n ≃ Word n where
  toFun u i := Bool.xor (x i) (u i)
  invFun w i := Bool.xor (x i) (w i)
  left_inv u := by
    funext i
    change Bool.xor (x i) (Bool.xor (x i) (u i)) = u i
    cases x i <;> cases u i <;> rfl
  right_inv w := by
    funext i
    change Bool.xor (x i) (Bool.xor (x i) (w i)) = w i
    cases x i <;> cases w i <;> rfl

private theorem fill_maskToPrefix {n : ℕ} (x : Stack) (u : Word n) :
    withPrefix x (maskToPrefix n x u) = flipStack u x := by
  funext i
  by_cases h : i < n <;> simp [withPrefix, maskToPrefix, flipStack, coordFlip, bitFlip, h]

private def clip {n : ℕ} (hn : 0 < n) (k : ℕ) : Fin n :=
  if hk : k < n then ⟨k, hk⟩ else ⟨0, hn⟩

private def frozen {n : ℕ} (hn : 0 < n) (f : Rule) (tail : Stack) : Strategy n :=
  fun w => clip hn (f (withPrefix tail w))

private theorem selected_prefix {n : ℕ} (hn : 0 < n) (f : Rule)
    (x y : Stack) (u v : Word n) (h : f (flipStack v y) < n) :
    (maskToPrefix n x u) (frozen hn f y (maskToPrefix n y v)) =
      (flipStack u x) (f (flipStack v y)) := by
  unfold frozen
  rw [fill_maskToPrefix]
  simp only [clip, dif_pos h]
  change Bool.xor (x (f (flipStack v y))) (u ⟨f (flipStack v y), h⟩) =
    coordFlip u (f (flipStack v y)) (x (f (flipStack v y)))
  simp [coordFlip, h, bitFlip]

private theorem clipped_count_le {n : ℕ} (hn : 0 < n) (f g : Rule) (xy : Stack × Stack) :
    ((Finset.univ : Finset (MaskPair n)).filter
      (fun m => flipPair m xy ∈ clippedWins n f g)).card ≤
    winningCount (frozen hn f xy.2) (frozen hn g xy.1) := by
  classical
  let e := (maskToPrefix n xy.1).prodCongr (maskToPrefix n xy.2)
  apply Finset.card_le_card_of_injOn e _ e.injective.injOn
  intro m hm
  rcases (Finset.mem_filter.mp hm).2 with ⟨⟨hx, hy⟩, hfn, hgn⟩
  apply Finset.mem_filter.mpr
  refine ⟨Finset.mem_univ _, ?_, ?_⟩
  · exact (selected_prefix hn f xy.1 xy.2 m.1 m.2 hfn).trans hx
  · exact (selected_prefix hn g xy.2 xy.1 m.2 m.1 hgn).trans hy

/- Count the visits of a finite family of measure-preserving transformations
to an event. Integrating the pointwise count recovers its probability. -/
private theorem orbit_bound {Ω M : Type*} [MeasurableSpace Ω] [Fintype M] [Nonempty M]
    {μ : Measure Ω} [IsProbabilityMeasure μ] (T : M → Ω → Ω)
    (hT : ∀ m, MeasurePreserving (T m) μ μ) {E : Set Ω} (hE : MeasurableSet E) (b : ℝ)
    (h : ∀ x, (((Finset.univ : Finset M).filter (fun m => T m x ∈ E)).card : ℝ)
      ≤ (Fintype.card M : ℝ) * b) : μ.real E ≤ b := by
  classical
  let I (m : M) := ((T m) ⁻¹' E).indicator (fun _ : Ω => (1 : ℝ))
  have hm (m : M) : MeasurableSet ((T m) ⁻¹' E) := (hT m).measurable hE
  have hI (m : M) : Integrable (I m) μ := (integrable_const _).indicator (hm m)
  have hInt (m : M) : (∫ x, I m x ∂μ) = μ.real E := by
    rw [show (∫ x, I m x ∂μ) = μ.real ((T m) ⁻¹' E) from integral_indicator_one (hm m)]
    exact (hT m).measureReal_preimage hE.nullMeasurableSet
  have hCount (x : Ω) : (∑ m : M, I m x) ≤ (Fintype.card M : ℝ) * b := by
    simpa only [I, Set.indicator_apply, Set.mem_preimage, Finset.sum_boole] using h x
  have hAvg := integral_mono
    (integrable_finset_sum Finset.univ (fun m _ => hI m))
    (integrable_const ((Fintype.card M : ℝ) * b)) hCount
  rw [integral_finset_sum _ (fun m _ => hI m)] at hAvg
  simp only [hInt, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    integral_const, measureReal_univ_eq_one, one_smul] at hAvg
  exact le_of_mul_le_mul_left hAvg (by exact_mod_cast Fintype.card_pos)

private theorem clipped_bound (hfinite : FiniteUpperBound) {n : ℕ} (hn : 0 < n)
    (f g : Rule) (hf : Measurable f) (hg : Measurable g) :
    pairLaw.real (clippedWins n f g) ≤ 7 / 20 := by
  classical
  apply orbit_bound (flipPair (n := n)) flipPair_preserving (measurableSet_clippedWins n hf hg)
  intro xy
  have hnat := calc
    20 * ((Finset.univ : Finset (MaskPair n)).filter
      (fun m => flipPair m xy ∈ clippedWins n f g)).card
        ≤ 20 * winningCount (frozen hn f xy.2) (frozen hn g xy.1) :=
          Nat.mul_le_mul_left _ (clipped_count_le hn f g xy)
    _ ≤ 7 * Fintype.card (Word n) ^ 2 := hfinite n hn _ _
  have hreal : 20 * (((Finset.univ : Finset (MaskPair n)).filter
      (fun m => flipPair m xy ∈ clippedWins n f g)).card : ℝ) ≤
      7 * (Fintype.card (MaskPair n) : ℝ) := by
    rw [Fintype.card_prod, ← sq]
    exact_mod_cast hnat
  linarith

private theorem measurable_upperBound (hfinite : FiniteUpperBound) (f g : Rule)
    (hf : Measurable f) (hg : Measurable g) : winProbability f g ≤ 7 / 20 := by
  have hmono : Monotone (fun k : ℕ => clippedWins (k+1) f g) := by
    intro i j hij z hz
    exact ⟨hz.1, lt_of_lt_of_le hz.2.1 (Nat.succ_le_succ hij),
      lt_of_lt_of_le hz.2.2 (Nat.succ_le_succ hij)⟩
  have hu : (⋃ k : ℕ, clippedWins (k+1) f g) = winningEvent f g := by
    ext z
    rw [Set.mem_iUnion]
    constructor
    · rintro ⟨k, hk⟩
      exact hk.1
    · intro hw
      exact ⟨max (f z.2) (g z.1), hw, by omega, by omega⟩
  apply ENNReal.toReal_le_of_le_ofReal (by norm_num)
  rw [← hu, hmono.measure_iUnion]
  apply iSup_le
  intro k
  exact (ENNReal.le_ofReal_iff_toReal_le (measure_ne_top _ _) (by norm_num)).2
    (clipped_bound hfinite (Nat.succ_pos k) f g hf hg)

/-- This applies to the full product sigma algebra and its completion. -/
theorem unrestrictedUpperBound_of_finite (hfinite : FiniteUpperBound) : UnrestrictedUpperBound := by
  intro f g hf hg
  have hf' := (Measure.quasiMeasurePreserving_snd (μ := stackLaw) (ν := stackLaw)).ae_eq_comp
    hf.ae_eq_mk
  have hg' := (Measure.quasiMeasurePreserving_fst (μ := stackLaw) (ν := stackLaw)).ae_eq_comp
    hg.ae_eq_mk
  have he : winningEvent f g =ᵐ[pairLaw] winningEvent (hf.mk f) (hg.mk g) := by
    filter_upwards [hf', hg'] with z hz₁ hz₂
    apply propext
    change (z.1 (f z.2) = true ∧ z.2 (g z.1) = true) ↔
      (z.1 (hf.mk f z.2) = true ∧ z.2 (hg.mk g z.1) = true)
    rw [show f z.2 = hf.mk f z.2 from hz₁, show g z.1 = hg.mk g z.1 from hz₂]
  have hp : winProbability f g = winProbability (hf.mk f) (hg.mk g) :=
    congrArg ENNReal.toReal (measure_congr he)
  rw [hp]
  exact measurable_upperBound hfinite _ _ hf.measurable_mk hg.measurable_mk


/-- Play a finite strategy on the first `n` hats of the observed stack. -/
def liftFiniteStrategy {n : ℕ} (f : Strategy n) : Rule :=
  fun x => (f (fun i : Fin n => x i)).val

theorem measurable_liftFiniteStrategy {n : ℕ} (f : Strategy n) :
    Measurable (liftFiniteStrategy f) := by
  exact (measurable_of_countable (fun w : Word n => (f w).val)).comp
    (measurable_pi_lambda _ fun i : Fin n => measurable_pi_apply (i : ℕ))

private theorem orbit_measure_of_count {Ω M : Type*}
    [MeasurableSpace Ω] [Fintype M] [Nonempty M]
    {μ : Measure Ω} [IsProbabilityMeasure μ] (T : M → Ω → Ω)
    (hT : ∀ m, MeasurePreserving (T m) μ μ) {E : Set Ω} (hE : MeasurableSet E)
    (c : ℕ) (h : ∀ x, ((Finset.univ : Finset M).filter (fun m => T m x ∈ E)).card = c) :
    μ.real E = (c : ℝ) / Fintype.card M := by
  classical
  let I (m : M) := ((T m) ⁻¹' E).indicator (fun _ : Ω => (1 : ℝ))
  have hm (m : M) : MeasurableSet ((T m) ⁻¹' E) := (hT m).measurable hE
  have hI (m : M) : Integrable (I m) μ := (integrable_const _).indicator (hm m)
  have hInt (m : M) : (∫ x, I m x ∂μ) = μ.real E := by
    rw [show (∫ x, I m x ∂μ) = μ.real ((T m) ⁻¹' E) from integral_indicator_one (hm m)]
    exact (hT m).measureReal_preimage hE.nullMeasurableSet
  have hCount (x : Ω) : (∑ m : M, I m x) = (c : ℝ) := by
    simpa only [I, Set.indicator_apply, Set.mem_preimage, Finset.sum_boole] using
      congrArg (fun k : ℕ => (k : ℝ)) (h x)
  have hAvg : (∫ x, ∑ m : M, I m x ∂μ) = (c : ℝ) := by
    simp only [hCount, integral_const, measureReal_univ_eq_one, one_smul]
  rw [integral_finset_sum _ (fun m _ => hI m)] at hAvg
  simp only [hInt, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hAvg
  exact (eq_div_iff (by exact_mod_cast Fintype.card_ne_zero)).2 (by
    rw [mul_comm]; exact hAvg)

theorem winProbability_liftFiniteStrategy {n : ℕ} (f g : Strategy n) :
    winProbability (liftFiniteStrategy f) (liftFiniteStrategy g) =
      (winningCount f g : ℝ) / (Fintype.card (Word n) : ℝ)^2 := by
  classical
  unfold winProbability
  rw [sq, ← Nat.cast_mul, ← Fintype.card_prod]
  apply orbit_measure_of_count (flipPair (n := n)) flipPair_preserving
    (measurableSet_winningEvent (measurable_liftFiniteStrategy f)
      (measurable_liftFiniteStrategy g))
  intro xy
  let e := (maskToPrefix n xy.1).prodCongr (maskToPrefix n xy.2)
  unfold winningCount
  have hp (x : Stack) (u : Word n) (i : Fin n) :
      flipStack u x i = maskToPrefix n x u i := by
    simp [flipStack, coordFlip, maskToPrefix, bitFlip, i.isLt]
  have hrel (m : MaskPair n) :
      flipPair m xy ∈ winningEvent (liftFiniteStrategy f) (liftFiniteStrategy g) ↔
        (e m).1 (f (e m).2) = true ∧ (e m).2 (g (e m).1) = true := by
    have h₁ : (fun i : Fin n => flipStack m.1 xy.1 i) = maskToPrefix n xy.1 m.1 :=
      funext (hp xy.1 m.1)
    have h₂ : (fun i : Fin n => flipStack m.2 xy.2 i) = maskToPrefix n xy.2 m.2 :=
      funext (hp xy.2 m.2)
    change flipStack m.1 xy.1 (f (fun i : Fin n => flipStack m.2 xy.2 i)).val = true ∧
      flipStack m.2 xy.2 (g (fun i : Fin n => flipStack m.1 xy.1 i)).val = true ↔ _
    rw [h₁, h₂, hp, hp]
    rfl
  exact Finset.card_bijective e e.bijective (fun m => by
    simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using hrel m)

end Levine
