import Levine.GradientNative

/-! The archived exterior prices give fifteen nonnegative integers.
For each edge, sum the weights of the exteriors containing it. The cost
of a mask is the sum of its edge weights. Over the sixteen character
masks the largest cost minus the smallest cost is the exact signed
spread appearing in the physical upper bound. -/

namespace Levine.GradientMixture

open Anchor CutSpace FiniteGame GradientColumn GradientCutIndex GradientDistance GradientMask GradientOrientation
open GradientPivotOptions GradientScreen GradientTransport QuotientBridge WeightedCuts Finset
open private le_range from Levine.GradientMask
open private signCode signs_read encoded from Levine.GradientNative
open scoped BigOperators

abbrev Weights := Fin 15 → ℕ

def physicalWeights (w : Weights) (v : Point) := w (numbered.symm v)

def edge (w : Weights) (j : Fin 15) : ℤ :=
  ∑ a : Fin 15, if (Quotient.simplexMask (a.val+1)).testBit j.val then (w a : ℤ) else 0

def cost (w : Weights) (mask : ℕ) : ℤ := ∑ j : Fin 15, if mask.testBit j.val then edge w j else 0

def entry (w : Weights) (cut neg : ℕ) (r : Fin 16) : ℤ :=
  cost w (cut &&& (neg ^^^ Quotient.simplexMask r.val))

def spreadBound (w : Weights) (cut neg : ℕ) := GradientMask.range (entry w cut neg)

theorem edge_eq (w : Weights) (j : Fin 15) : edge w j = edgeWeight (physicalWeights w) (numbered j) := by
  unfold edgeWeight
  rw [← Equiv.sum_comp numbered (fun v => if member v.val (numbered j) then (physicalWeights w v : ℤ) else 0)]
  apply sum_congr rfl
  intro a _
  have he := simplex_bit (⟨a.val+1, by omega⟩ : Fin 16) j
  simp only [physicalWeights, numbered.symm_apply_apply]
  rw [he]
  rfl

theorem entry_eq (w : Weights) (c n : ℕ) (r : Fin 16) :
    entry w c n r = GradientDistance.distance (physicalWeights w) (cutBits c) (signBits n) (pointOfNat r.val) := by
  unfold entry cost GradientDistance.distance
  rw [← Equiv.sum_comp numbered (fun v => edgeWeight (physicalWeights w) v *
    indicator (cutBits c v && decide (signBits n v ≠ dot (pointOfNat r.val) v.val)))]
  apply sum_congr rfl
  intro j _
  rw [edge_eq, Nat.testBit_and, Nat.testBit_xor, simplex_bit]
  simp only [signBits, cutBits, numbered.symm_apply_apply, member]
  exact (by intro a b e k; cases a <;> cases b <;> fin_cases e <;> simp [indicator] :
    ∀ a b : Bool, ∀ e : Bit, ∀ k : ℤ, (if a && (b != decide (e≠0)) then k else 0) =
      k * indicator (a && decide ((if b then (1 : Bit) else 0) ≠ e))) _ _ _ _

theorem spread_eq (w : Weights) (c n : ℕ) :
    spread (physicalWeights w) (signedCut (cutBits c) (signBits n)) = spreadBound w c n := by
  rw [spread_distance]
  change GradientMask.range (GradientDistance.distance _ _ _) = GradientMask.range _
  have all : ∀ t : Four, ∃ r : Fin 16, pointOfNat r.val=t := by decide
  apply le_antisymm
  · apply le_range
    intro t s
    obtain ⟨a, rfl⟩ := all t
    obtain ⟨b, rfl⟩ := all s
    exact ⟨a,b,by rw [entry_eq, entry_eq]⟩
  · apply le_range
    exact fun a b => ⟨pointOfNat a.val, pointOfNat b.val, by rw [entry_eq, entry_eq]⟩

/-- The canonical syndrome representation can alter signs away from a
cut and add an affine character on the cut itself. Every exterior
mixture assigns the resulting two masks the same spread. -/
theorem same_syndrome (w : Weights) (c x y : ℕ) (t : Four) (d : Bit)
    (onCut : ∀ v, cutBits c v = true → signBits x v = signBits y v + phase t d v) :
    spreadBound w c x = spreadBound w c y := by
  have e : signedCut (cutBits c) (signBits x) = act (phase t d) (signedCut (cutBits c) (signBits y)) := by
    funext v
    cases h : cutBits c v
    · simp [signedCut, act, h]
    · simp only [signedCut, act, h, if_true, onCut v h, GradientSwitch.character_add, mul_comm]
  rw [← spread_eq, ← spread_eq, e, affine_spread]

def signedBound {m : ℕ} (w : Weights) (a n : Point → ℕ) (o c u : ℕ) (first : Option (Fin m)) : ℤ :=
  max 0 (univ.sup' univ_nonempty fun s : Fin (2^m) =>
    if GradientNative.options a n u s.val first then spreadBound w c (o ^^^ negativeMask m a n u s.val) else 0)

theorem signed_le {m : ℕ} (w : Weights) (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c u : ℕ) (first : Option (Fin m)) (hc : ∀ t, cutBits c (piv t) = u.testBit t.val) :
    (oriented piv (coeff a n) o).cap (physicalWeights w) (cutBits c) ≤ signedBound w a n (pack o) c u first := by
  apply cap_le_normalized _ _ _ first _ (le_max_left _ _)
  intro r norm valid
  let s := signCode r
  have read : positiveSigns m s.val = r := signs_read r
  have hvalid := valid
  rw [← read] at hvalid
  have option : GradientNative.options a n u s.val first := encoded piv a n o c u first hc r norm valid
  have hword := option_word piv a n o c u s.val hc hvalid
  rw [read] at hword
  rw [← hword, spread_eq]
  let test (s : Fin (2^m)) : ℤ := if GradientNative.options a n u s.val first then
      spreadBound w c (pack o ^^^ negativeMask m a n u s.val) else 0
  have valueAt : test s = spreadBound w c (pack o ^^^ negativeMask m a n u s.val) :=
    if_pos option
  exact (valueAt ▸ le_sup' test (mem_univ s)).trans (le_max_right 0 _)

/-- A verified price vector for each normalized orientation rules out
every strategy supported on the supplied physical cut space. -/
theorem rejects_space {N m : ℕ} (i j : Point → Fin N) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t k, (b t).val (piv k) = if t=k then 1 else 0)
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val)
    {I : Type*} (q : I → GraphicGradient.Cycle (fun t => (b t).val)) (full : GraphicGradient.Spans q)
    (a n : Point → ℕ) (support : ∀ t v, |coeff a n t v| = GradientBasis.level ((b t).val v))
    (tested : ∀ h, (q h).product (coeff a n) = (-1)^(q h).size)
    (w : Fin 1024 → Weights) (pos : ∀ z, ∃ t, 0<w z t) (first : Fin (2^m) → Option (Fin m))
    (reject : ∀ z, 5*(∑ u : Fin (2^m), signedBound (w z) a n (pack (CensusOrientation.bitRepresentative z))
      (rowMask rows u) u.val (first u)) ≤ 16*(2^m : ℕ)*(∑ t, (w z t : ℤ)))
    (f : Word N → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  intro high
  obtain ⟨z, needs⟩ := high_requires_native i j piv b sys q full (coeff a n) support tested
  obtain ⟨t, ht⟩ := pos z
  have positive : 0 < physicalWeights (w z) (numbered t) := by simpa only [physicalWeights, numbered.symm_apply_apply] using ht
  have lower := needs _ ⟨_, positive⟩ f high
  let o := CensusOrientation.bitRepresentative z
  let cap := (oriented piv (coeff a n) o).cap (physicalWeights (w z))
  have count : Nat.card (LinearMap.range (cutMap i j)) = 2^m := by simpa using Nat.card_congr (cuts b).symm
  have weightTotal : (∑ v, (physicalWeights (w z) v : ℤ)) = ∑ t, (w z t : ℤ) := by
    simpa only [physicalWeights, numbered.symm_apply_apply] using
      (Equiv.sum_comp numbered (fun v => (physicalWeights (w z) v : ℤ))).symm
  change 16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ v, (physicalWeights (w z) v : ℤ)) <
      5*QuotientBridge.rangeSum (cutMap i j) (fun x => cap (bits x)) at lower
  rw [count, weightTotal, GradientNative.physical_rows i j b rows read cap] at lower
  apply (not_lt_of_ge (reject z)) (lower.trans_le ?_)
  apply mul_le_mul_of_nonneg_left _ (by decide)
  apply sum_le_sum
  intro u _
  have active (t : Fin m) : cutBits (rowMask rows u) (piv t) = u.val.testBit t.val := by
    rw [cut_rowMask b rows read, at_pivot b piv sys]
  exact signed_le _ piv a n o _ u.val (first u) active

end Levine.GradientMixture
