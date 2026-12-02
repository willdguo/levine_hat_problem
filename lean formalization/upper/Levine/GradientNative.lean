import Levine.GradientColumn
import Levine.GradientPivotOptions

/-! A finite test for a physical cut space with a systematic signed
matrix. The inputs to the numerical test are row and column masks. It
may use an unsigned estimate on any subset of the cuts and a signed
estimate on the rest. The exterior used to reject an orientation may
depend on that orientation. -/

namespace Levine.GradientNative

open Anchor CutSpace FiniteGame GradientColumn GradientCutIndex GradientDistance GradientMask GradientOrientation
open GradientPivotOptions GradientScreen GradientTransport QuotientBridge WeightedCuts Finset
open private cut_intersection from Levine.GradientMask
open scoped BigOperators

inductive Price
  | all
  | one (exterior : Fin 15)
  deriving DecidableEq

def Price.weights : Price → Point → ℕ
  | .all => fun _ => 1
  | .one s => single (numbered s)

def Price.scale : Price → ℤ | .all => 8 | .one _ => 1

def Price.total : Price → ℤ | .all => 15 | .one _ => 1

def Price.sliced (p : Price) (c : ℕ) := match p with
  | .all => c | .one s => c &&& Quotient.simplexMask (s.val+1)

private theorem positive_weights (p : Price) : ∃ v, 0 < p.weights v := by
  cases p with
  | all => exact ⟨numbered 0, by decide⟩
  | one s => exact ⟨numbered s, by simp [Price.weights, single]⟩

private theorem total_weights (p : Price) : (∑ v, (p.weights v : ℤ)) = p.total := by
  cases p with
  | all => simp [Price.weights, Price.total]
  | one s => simp [Price.weights, Price.total, single]

private theorem scale_nonneg (p : Price) : 0 ≤ p.scale := by cases p <;> norm_num [Price.scale]

def unsignedBound (p : Price) (c : ℕ) : ℤ :=
  p.scale * univ.sup' univ_nonempty (entry (p.sliced c) 0)

private theorem distance_zero (p : Price) (c : ℕ) (t : Four) :
    GradientDistance.distance p.weights (cutBits c) (signBits 0) t =
      p.scale * ordinary (cutBits (p.sliced c)) (signBits 0) t := by
  cases p with
  | all => exact uniform_distance _ _ _
  | one s => simp only [Price.weights, Price.sliced, Price.scale, one_mul, single_distance, cut_intersection]

theorem unsigned_le (p : Price) (c : ℕ) : unsigned p.weights (cutBits c) ≤ unsignedBound p c := by
  apply sup'_le
  intro t _
  obtain ⟨a, rfl⟩ := (by decide : ∀ t : Four, ∃ a : Fin 16, pointOfNat a.val=t) t
  have eq : (∑ v, edgeWeight p.weights v * indicator (cutBits c v && member (pointOfNat a.val) v)) =
      GradientDistance.distance p.weights (cutBits c) (signBits 0) (pointOfNat a.val) := by
    unfold GradientDistance.distance
    apply sum_congr rfl
    intro v _
    simp [ member, signBits, cutBits, ne_comm]
  rw [eq, distance_zero, ordinary_entry]
  exact mul_le_mul_of_nonneg_left (le_sup' (entry _ 0) (mem_univ a)) (scale_nonneg p)

/-- The numerical scan fixes one pivot sign and disregards all inactive
pivots. A nonpivot column is discarded as soon as its signed magnitude
exceeds one. -/
def options {m : ℕ} (a n : Point → ℕ) (u s : ℕ) (first : Option (Fin m)) : Prop :=
  (∀ t : Fin m, s.testBit t.val = true → u.testBit t.val = true) ∧
  (∀ t ∈ first, s.testBit t.val = false) ∧
  ∀ v, |GradientColumn.value m (a v) (n v) u s| ≤ 1

instance {m : ℕ} (a n : Point → ℕ) (u s : ℕ) (first : Option (Fin m)) :
    Decidable (options a n u s first) := by unfold options; infer_instance

def signedBound {m : ℕ} (p : Price) (a n : Point → ℕ) (o c u : ℕ) (first : Option (Fin m)) : ℤ :=
  max 0 (univ.sup' univ_nonempty fun s : Fin (2^m) =>
    if options a n u s.val first then p.scale * distanceRange (p.sliced c) (o ^^^ negativeMask m a n u s.val) else 0)

private def signCode {m : ℕ} (r : Fin m → Bool) : Fin (2^m) :=
  GraphicMinor.Codes.word (fun t => if r t then 0 else 1)

private theorem signs_read {m : ℕ} (r : Fin m → Bool) : positiveSigns m (signCode r).val = r := by
  funext t
  have eq := congrFun (GraphicMinor.Codes.vector_word (fun t => if r t then (0 : Bit) else 1)) t
  change (if (signCode r).val.testBit t.val then (1 : Bit) else 0) = (if r t then 0 else 1) at eq
  cases hs : (signCode r).val.testBit t.val <;> cases hr : r t <;> simp_all [positiveSigns]

private theorem mag {m : ℕ} (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c u s : ℕ) (hc : ∀ t, cutBits c (piv t) = u.testBit t.val)
    (valid : correctSupport (cutBits c) ((oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s)))
    (v : Point) : |GradientColumn.value m (a v) (n v) u s| ≤ 1 := by
  have hv := valid v
  have one : |(oriented piv (coeff a n) o).gradient (cutBits c) (positiveSigns m s) v| ≤ 1 := by
    cases h : cutBits c v with
    | false => simp only [h, Bool.false_eq_true, if_false] at hv; simp [hv]
    | true => simp only [h, if_true] at hv; rcases hv with e | e <;> simp [e]
  have absolute : |GradientSwitch.character (o v)| = 1 := (by decide : ∀ x : Bit, |GradientSwitch.character x|=1) _
  simpa only [gradient_value piv a n o (cutBits c) u s hc v, abs_mul, absolute, one_mul] using one

private theorem encoded {m : ℕ} (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c u : ℕ) (first : Option (Fin m)) (hc : ∀ t, cutBits c (piv t) = u.testBit t.val)
    (r : Fin m → Bool) (norm : normalized (oriented piv (coeff a n) o) (cutBits c) first r)
    (valid : correctSupport (cutBits c) ((oriented piv (coeff a n) o).gradient (cutBits c) r)) :
    options a n u (signCode r).val first := by
  let s := signCode r
  have read : positiveSigns m s.val = r := signs_read r
  have hvalid := valid
  rw [← read] at hvalid
  refine ⟨?_, ?_, mag piv a n o c u s.val hc hvalid⟩
  · intro t ht
    change s.val.testBit t.val = true at ht
    by_contra h
    have zero : cutBits c (piv t)=false := by simpa [hc] using Bool.eq_false_iff.mpr h
    have plus := norm.1 t zero
    have bit := congrFun read t
    simp [positiveSigns, ht, plus] at bit
  · intro t ht
    have plus := norm.2 t ht
    have bit := congrFun read t
    cases e : s.val.testBit t.val <;> simp_all [positiveSigns]

/-- An empty list of admissible pivot signs for even one represented cut
contradicts the existence of the physical graph. -/
theorem options_nonempty {N m : ℕ} (i j : Point → Fin N) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t k, (b t).val (piv k) = if t=k then 1 else 0)
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val)
    {I : Type*} (q : I → GraphicGradient.Cycle (fun t => (b t).val)) (full : GraphicGradient.Spans q)
    (a n : Point → ℕ) (support : ∀ t v, |coeff a n t v| = GradientBasis.level ((b t).val v))
    (tested : ∀ h, (q h).product (coeff a n) = (-1)^(q h).size)
    (u : Fin (2^m)) (first : Option (Fin m)) : ∃ s : Fin (2^m), options a n u.val s.val first := by
  let o := fun _ : Point => (0 : Bit)
  obtain ⟨r, norm, valid⟩ := every_cut_has_option i j piv b sys q full (coeff a n) support tested o (cuts b u) first
  rw [← cut_rowMask b rows read u] at norm valid
  have active (t : Fin m) : cutBits (rowMask rows u) (piv t) = u.val.testBit t.val := by
    rw [cut_rowMask b rows read, at_pivot b piv sys]
  exact ⟨signCode r, encoded piv a n o _ u.val first active r norm valid⟩

theorem signed_le {m : ℕ} (p : Price) (piv : Fin m → Point) (a n : Point → ℕ) (o : Point → Bit)
    (c u : ℕ) (first : Option (Fin m)) (hc : ∀ t, cutBits c (piv t) = u.testBit t.val) :
    (oriented piv (coeff a n) o).cap p.weights (cutBits c) ≤ signedBound p a n (pack o) c u first := by
  apply cap_le_normalized _ _ _ first _ (le_max_left _ _)
  intro r norm valid
  let s := signCode r
  have read : positiveSigns m s.val = r := signs_read r
  have hvalid := valid
  rw [← read] at hvalid
  have option : options a n u s.val first := encoded piv a n o c u first hc r norm valid
  have eq : spread p.weights ((oriented piv (coeff a n) o).gradient (cutBits c) r) =
      p.scale * distanceRange (p.sliced c) (pack o ^^^ negativeMask m a n u s.val) := by
    rw [← read]
    cases p with
    | all => exact uniform_option piv a n o c u s.val hc hvalid
    | one t => simpa only [Price.weights, Price.scale, Price.sliced, one_mul] using exterior_option piv a n o c u s.val hc hvalid t
  let test (s : Fin (2^m)) : ℤ := if options a n u s.val first then
      p.scale * distanceRange (p.sliced c) (pack o ^^^ negativeMask m a n u s.val) else 0
  have at_s := le_sup' test (mem_univ s)
  exact eq.le.trans ((by simpa only [test, if_pos option] using at_s : _ ≤ univ.sup' univ_nonempty test).trans
    (le_max_right 0 _))

theorem physical_rows {N m : ℕ} (i j : Point → Fin N)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val) (cap : (Point → Bool) → ℤ) :
    QuotientBridge.rangeSum (cutMap i j) (fun x => cap (bits x)) =
      ∑ u : Fin (2^m), cap (cutBits (rowMask rows u)) := by
  have eq := (sum_rows b rows read cap).symm
  refine Eq.trans ?_ eq
  unfold QuotientBridge.rangeSum
  apply Finset.sum_congr _ (fun _ _ => rfl)
  exact congrArg (fun T : Fintype (LinearMap.range (cutMap i j)) => @Finset.univ _ T) (Subsingleton.elim _ _)

/-- If all 1,024 normalized orientations pass an integer rejection test,
the cut space cannot realize a high graph. The test includes every cut
and every possible pivot sign vector for the supplied basis. -/
theorem rejects_space {N m : ℕ} (i j : Point → Fin N) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t k, (b t).val (piv k) = if t=k then 1 else 0)
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val)
    {I : Type*} (q : I → GraphicGradient.Cycle (fun t => (b t).val)) (full : GraphicGradient.Spans q)
    (a n : Point → ℕ) (support : ∀ t v, |coeff a n t v| = GradientBasis.level ((b t).val v))
    (tested : ∀ h, (q h).product (coeff a n) = (-1)^(q h).size)
    (price : Fin 1024 → Price) (first : Fin (2^m) → Option (Fin m))
    (inspected : Fin 1024 → Fin (2^m) → Bool)
    (reject : ∀ z, 5*(∑ u : Fin (2^m), if inspected z u then
        signedBound (price z) a n (pack (CensusOrientation.bitRepresentative z)) (rowMask rows u) u.val (first u)
      else unsignedBound (price z) (rowMask rows u)) ≤ 16*(2^m : ℕ)*(price z).total)
    (f : Word N → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  intro high
  obtain ⟨z, needs⟩ := high_requires_native i j piv b sys q full (coeff a n) support tested
  have lower := needs (price z).weights (positive_weights _) f high
  let o := CensusOrientation.bitRepresentative z
  let cap := (oriented piv (coeff a n) o).cap (price z).weights
  have count : Nat.card (LinearMap.range (cutMap i j)) = 2^m := by
    simpa using Nat.card_congr (cuts b).symm
  change 16*(Nat.card (LinearMap.range (cutMap i j)) : ℤ)*(∑ t, ((price z).weights t : ℤ)) <
      5*QuotientBridge.rangeSum (cutMap i j) (fun x => cap (bits x)) at lower
  rw [count, total_weights, physical_rows i j b rows read cap] at lower
  apply (not_lt_of_ge (reject z)) (lower.trans_le ?_)
  apply mul_le_mul_of_nonneg_left _ (by decide)
  apply sum_le_sum
  intro u _
  have active (t : Fin m) : cutBits (rowMask rows u) (piv t) = u.val.testBit t.val := by
    rw [cut_rowMask b rows read, at_pivot b piv sys]
  cases h : inspected z u with
  | false => exact ((oriented piv (coeff a n) o).cap_le_unsigned _ _).trans (unsigned_le _ _)
  | true => exact signed_le _ piv a n o _ u.val (first u) active

end Levine.GradientNative
