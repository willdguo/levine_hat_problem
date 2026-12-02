import Levine.FiveHatDistinct
import Levine.FiveHatHiddenSigns

/-! An arbitrary rule can inspect the five graph hats and any number
of independent fair hats. On a fixed five-bin orbit, its output
specifies a decoding label, a bin, and a sign. This file relates its
actual scores to the certified movement bound. -/

namespace Levine.FiveHats.Distinct

open Certificate FiniteGame Finset HiddenSigns
open scoped BigOperators

abbrev Rule (m : ℕ) := FlipPattern → Word m → Payload

noncomputable def observedLaw {m : ℕ} (f : Rule m) : Law :=
  Decoder.ofHidden (fun _ : Word m => weight m) (fun _ => weight_nonneg m) (weight_total m) f

def average {m : ℕ} (F : FlipPattern → Word m → ℚ) : ℚ :=
  ∑ x, uniform x * ∑ h, weight m * F x h

theorem average_add {m : ℕ} (f g : FlipPattern → Word m → ℚ) :
    average (fun x h => f x h + g x h) = average f + average g := by
  simp [average, mul_add, Finset.sum_add_distrib]

theorem average_sub {m : ℕ} (f g : FlipPattern → Word m → ℚ) :
    average (fun x h => f x h - g x h) = average f - average g := by
  simp [average, mul_sub, Finset.sum_sub_distrib]

theorem average_neg {m : ℕ} (f : FlipPattern → Word m → ℚ) :
    average (fun x h => -f x h) = -average f := by
  simp [average, Finset.sum_neg_distrib]

theorem average_mono {m : ℕ} {f g : FlipPattern → Word m → ℚ}
    (hf : ∀ x h, f x h ≤ g x h) : average f ≤ average g := by
  apply sum_le_sum
  intro x _
  apply mul_le_mul_of_nonneg_left _ (by norm_num [uniform])
  exact sum_le_sum fun h _ => mul_le_mul_of_nonneg_left (hf x h) (weight_nonneg m)

theorem average_abs {m : ℕ} (f : FlipPattern → Word m → ℚ) :
    |average f| ≤ average (fun x h => |f x h|) := by
  apply abs_le.mpr
  constructor
  · rw [← average_neg]
    exact average_mono fun x h => neg_abs_le (f x h)
  · exact average_mono fun x h => le_abs_self (f x h)

theorem average_visible (m : ℕ) (f : FlipPattern → ℚ) :
    average (fun x (_ : Word m) => f x) = ∑ x, uniform x * f x := by
  unfold average
  simp only [← Finset.sum_mul, weight_total, one_mul]

private theorem movement_average {m : ℕ} (f : Rule m) (u : Move → ℚ) :
    (∑ j, u j * moveMass (observedLaw f) j) =
      average (fun x h => if active x (f x h).1 then u (x, (f x h).2) else 0) := by
  rw [sum_moveMass]
  unfold observedLaw average
  rw [expectation_ofHidden]

def selectedPhase (z : FlipPattern) (mode : Mode) : ℤ :=
  if mode.2 then binSign z mode.1 else -binSign z mode.1

def referenceMode (x : FlipPattern) : Mode :=
  (⟨(cell x).val, Nat.lt_trans (cell x).isLt (by decide)⟩, true)

/-- On a mixed word, keeping its reference decoder label keeps the
corresponding positive reference bin. -/
def Aligned {m : ℕ} (f : Rule m) : Prop :=
  ∀ x h, referenceCell true x < 5 → (f x h).1 = referenceLabel x →
    (f x h).2 = referenceMode x

private theorem phase_reference (z x : FlipPattern) :
    selectedPhase z (referenceMode x) = wordSign z (cell x) := by
  simp [selectedPhase, referenceMode, binSign, (cell x).isLt]

private def baseline (z x : FlipPattern) : ℤ :=
  if referenceCell true x < 5 then wordSign z (cell x) else 0

private def delta {m : ℕ} (f : Rule m) (z x : FlipPattern) (h : Word m) : ℤ :=
  if active x (f x h).1 then jump (x, (f x h).2) z else 0

private theorem phase_split {m : ℕ} (f : Rule m) (hf : Aligned f) (z x : FlipPattern)
    (h : Word m) :
    (if referenceCell true x < 5 then selectedPhase z (f x h).2 else 0) =
      baseline z x + delta f z x h := by
  by_cases hm : referenceCell true x < 5
  · have hn : referenceCell true x ≠ 5 := by omega
    by_cases hr : (f x h).1 = referenceLabel x
    · simp [hm, baseline, delta, active, hr, hf x h hm hr, phase_reference]
    · simp [hm, hn, hr, baseline, delta, active, jump, selectedPhase]
  · simp [hm, baseline, delta, active]

def mixedScore {m : ℕ} (f : Rule m) (z : FlipPattern) (u : Hat m) : ℚ :=
  average fun x h => (value x h u : ℚ) *
    ((if referenceCell true x < 5 then selectedPhase z (f x h).2 else 0 : ℤ) : ℚ)

private def monoScore {m : ℕ} (f : Rule m) (z : FlipPattern) (u : Hat m) : ℚ :=
  average fun x h => (value x h u : ℚ) *
    ((if referenceCell true x < 5 then 0 else selectedPhase z (f x h).2 : ℤ) : ℚ)

def actualScore {m : ℕ} (f : Rule m) (z : FlipPattern) (u : Hat m) : ℚ :=
  average fun x h => (value x h u : ℚ) * (selectedPhase z (f x h).2 : ℚ)

private theorem score_split {m : ℕ} (f : Rule m) (z : FlipPattern) (u : Hat m) :
    actualScore f z u = mixedScore f z u + monoScore f z u := by
  unfold actualScore mixedScore monoScore
  rw [← average_add]
  congr 1
  funext x h
  by_cases hc : referenceCell true x < 5 <;> simp [hc]

private theorem mixed_parts {m : ℕ} (f : Rule m) (hf : Aligned f)
    (z : FlipPattern) (u : Hat m) :
    mixedScore f z u =
      average (fun x h => (value x h u : ℚ) * (baseline z x : ℚ)) +
      average (fun x h => (value x h u : ℚ) * (delta f z x h : ℚ)) := by
  unfold mixedScore
  simp_rw [phase_split f hf, Int.cast_add, mul_add]
  exact average_add _ _

set_option maxHeartbeats 0 in
private theorem baseline_checked : ∀ (z : FlipPattern) (i : Head),
    (∑ x, wordSign x i * baseline z x) = referenceInt z i := by
  intro z
  fin_cases z <;> decide +kernel

private theorem head_baseline (m : ℕ) (z : FlipPattern) (i : Head) :
    average (fun x (h : Word m) => (value x h (.inl i) : ℚ) * (baseline z x : ℚ)) =
      data.reference z i := by
  change average (fun x (_ : Word m) => (wordSign x i : ℚ) * (baseline z x : ℚ)) = _
  rw [average_visible, reference_eq]
  simp only [uniform, ← Finset.mul_sum, ← Int.cast_mul, ← Int.cast_sum, baseline_checked]
  ring

private theorem hidden_baseline (m : ℕ) (z : FlipPattern) (i : Fin m) :
    average (fun x (h : Word m) => (value x h (.inr i) : ℚ) * (baseline z x : ℚ)) = 0 := by
  have s : (∑ h : Word m, (signed (h i) : ℚ)) = 0 := by exact_mod_cast sum_signed_coordinate i
  have inner (x : FlipPattern) :
      (∑ h : Word m, weight m * ((signed (h i) : ℚ) * (baseline z x : ℚ))) = 0 := by
    simp only [← Finset.mul_sum, ← Finset.sum_mul, s, zero_mul, mul_zero]
  simp only [average, value, inner, mul_zero, Finset.sum_const_zero]

private theorem head_mixed {m : ℕ} (f : Rule m) (hf : Aligned f) (z : FlipPattern) (i : Head) :
    mixedScore f z (.inl i) = data.reference z i +
      ∑ j, data.change z i j * moveMass (observedLaw f) j := by
  rw [mixed_parts f hf, head_baseline, movement_average]
  congr 2
  funext x h
  by_cases ha : active x (f x h).1 <;> simp [value, delta, ha, data]

private theorem outside_mixed {m : ℕ} (f : Rule m) (hf : Aligned f) (z : FlipPattern) (i : Fin m) :
    |mixedScore f z (.inr i)| ≤ ∑ j, data.outside z j * moveMass (observedLaw f) j := by
  rw [mixed_parts f hf, hidden_baseline, zero_add, movement_average]
  apply (average_abs _).trans
  apply average_mono
  intro x h
  by_cases ha : active x (f x h).1
  · cases hi : h i <;> simp [value, signed, hi, delta, ha, data]
  · simp [delta, ha]

private theorem monochrome_heads : ∀ (x : FlipPattern) (i j : Head),
    ¬ referenceCell true x < 5 → wordSign x i = wordSign x j := by decide +kernel

private theorem monochrome_mass :
    (∑ x, uniform x * (if referenceCell true x < 5 then 0 else 1)) = 1/16 := by decide +kernel

private theorem selected_unit : ∀ (z : FlipPattern) (bs : Mode),
    |(selectedPhase z bs : ℚ)| = 1 := by decide +kernel

private theorem mono_head_equal {m : ℕ} (f : Rule m) (z : FlipPattern) (i j : Head) :
    monoScore f z (.inl i) = monoScore f z (.inl j) := by
  unfold monoScore
  congr 1
  funext x h
  by_cases hx : referenceCell true x < 5
  · simp [hx]
  · simp [hx, value, monochrome_heads x i j hx]

private theorem mono_outside {m : ℕ} (f : Rule m) (z : FlipPattern) (u v : Hat m)
    (huv : location u = none ∨ location v = none) :
    monoScore f z u - monoScore f z v ≤ 1/16 := by
  rw [monoScore, monoScore, ← average_sub]
  calc
    _ ≤ average (fun x h => if referenceCell true x < 5 then 0
        else |(value x h u : ℚ) - (value x h v : ℚ)|) := by
      apply average_mono
      intro x h
      by_cases hx : referenceCell true x < 5
      · simp [hx]
      · simp only [hx, ↓reduceIte, ← sub_mul]
        exact (le_abs_self _).trans_eq (by rw [abs_mul, selected_unit, mul_one])
    _ ≤ ∑ x, uniform x * (if referenceCell true x < 5 then 0 else 1) := by
      apply sum_le_sum
      intro x _
      apply mul_le_mul_of_nonneg_left _ (by norm_num [uniform])
      by_cases hx : referenceCell true x < 5
      · simp [hx]
      · simpa [hx] using difference_mean x u v huv
    _ = _ := monochrome_mass

def actualMeanHalfRange {m : ℕ} (f : Rule m) : ℚ :=
  (∑ z : FlipPattern, (univ.sup' univ_nonempty (actualScore f z) -
    univ.inf' univ_nonempty (actualScore f z))) / 64

/-- The two monochromatic words cost at most 1/16 whenever an outside
hat occurs. This comparison applies to any cyclic reference assignment. -/
theorem actualMean_le_envelope {m : ℕ} (f : Rule m) (hhead : FlipPattern → Head → ℚ)
    (out : FlipPattern → ℚ) (on : ∀ z i, mixedScore f z (.inl i) = hhead z i)
    (off : ∀ z j, |mixedScore f z (.inr j)| ≤ out z) :
    actualMeanHalfRange f ≤
      (∑ z, univ.sup' univ_nonempty (contrastValue (hhead z) (out z))) / 64 := by
  unfold actualMeanHalfRange
  apply div_le_div_of_nonneg_right _ (by norm_num)
  apply sum_le_sum
  intro z _
  have hon (u : Hat m) (i : Head) (h : location u = some i) : mixedScore f z u = hhead z i := by
    cases u with
    | inl j =>
      have hij : j = i := Option.some.inj h
      subst i
      exact on z j
    | inr j => cases h
  have hoff (u : Hat m) (h : location u = none) : |mixedScore f z u| ≤ out z := by
    cases u with
    | inl i => cases h
    | inr j => exact off z j
  have hm (u v : Hat m) (i j : Head) (hu : location u = some i) (hv : location v = some j) :
      monoScore f z u = monoScore f z v := by
    cases u with
    | inr k => cases hu
    | inl k =>
      cases v with
      | inr l => cases hv
      | inl l => exact mono_head_equal f z k l
  obtain ⟨u, _, hu⟩ := exists_mem_eq_sup' univ_nonempty (actualScore f z)
  obtain ⟨v, _, hv⟩ := exists_mem_eq_inf' univ_nonempty (actualScore f z)
  rw [hu, hv, score_split, score_split]
  exact physical_contrast_le location (mixedScore f z) (monoScore f z) (hhead z) (out z)
    hon hoff hm (mono_outside f z) u v

/-- The displacement of every unobserved hat is controlled by the
same moved mass, even when the rule chooses its output using that
hat's own sign. -/
theorem actualMean_le_model {m : ℕ} (f : Rule m) (hf : Aligned f) :
    actualMeanHalfRange f ≤ data.meanHalfRange (moveMass (observedLaw f)) := by
  let p := moveMass (observedLaw f)
  have h := actualMean_le_envelope f
    (fun z i => data.reference z i + ∑ j, data.change z i j * p j)
    (fun z => ∑ j, data.outside z j * p j) (head_mixed f hf) (outside_mixed f hf)
  simpa only [Moves.meanHalfRange, sumMax, Moves.contrast_eq] using h

/-- Each of the five distinct normals bounds the actual mean half-range
of the rule by 2/5, for every number of independent unobserved hats. -/
theorem checked_physical_upper {m : ℕ} (a : Fin 5) (f : Rule m) (hf : Aligned f)
    (hc : Consistent a (observedLaw f))
    (hcut : ∀ i, (16/5 : ℚ) ≤ expectation uniform (observedLaw f)
      (fun x y => (Exclusions.exterior 1 (chosenCut i) (graphWord x) y.1 : ℚ))) :
    actualMeanHalfRange f ≤ 2/5 :=
  (actualMean_le_model f hf).trans (checked_distinct_upper a (observedLaw f) hc hcut)

/-- On these normals the five positive labels and their five negative
partners occupy ten distinct positions. The other labels may take
either sign in the outside bin. -/
def Matches (a : Fin 5) (r : Label) (bs : Mode) : Prop :=
  if hb : bs.1.val < 5 then
    if bs.2 then r = labels ⟨bs.1.val, hb⟩ else r = pairedLabel ⟨bs.1.val, hb⟩ a
  else ∀ j : Head, r ≠ labels j ∧ r ≠ pairedLabel j a

private def headMode (i : Head) (sg : Bool) : Mode :=
  (⟨i.val, Nat.lt_trans i.isLt (by decide)⟩, sg)

noncomputable def decodeMode (a : Fin 5) (r : Label) (outsideSign : Bool) : Mode :=
  if hp : ∃ i : Head, r = labels i then headMode hp.choose true
  else if hn : ∃ i : Head, r = pairedLabel i a then headMode hn.choose false
  else (5, outsideSign)

private theorem decode_matches (a : Fin 5) (r : Label) (s : Bool) :
    Matches a r (decodeMode a r s) := by
  classical
  by_cases hp : ∃ i : Head, r = labels i
  · simpa only [decodeMode, hp, ↓reduceDIte, Matches, headMode, hp.choose.isLt, ↓reduceIte]
      using hp.choose_spec
  · by_cases hn : ∃ i : Head, r = pairedLabel i a
    · simpa only [decodeMode, hp, hn, ↓reduceDIte, Matches, headMode, hn.choose.isLt, ↓reduceIte]
        using hn.choose_spec
    · simp only [decodeMode, hp, hn, ↓reduceDIte, Matches]
      exact fun i => ⟨fun h => hp ⟨i,h⟩, fun h => hn ⟨i,h⟩⟩

private theorem positive_injective : Function.Injective labels := by decide +kernel
private theorem separated : ∀ (a : Fin 5) (i j : Head), pairedLabel j a ≠ labels i := by
  decide +kernel

private theorem reference_of_matches (a : Fin 5) (x : FlipPattern) (r : Label) (bs : Mode)
    (hm : Matches a r bs) (hr : r = referenceLabel x) : bs = referenceMode x := by
  obtain ⟨b,sg⟩ := bs
  by_cases hb : b.val < 5
  · let j : Head := ⟨b.val,hb⟩
    cases sg with
    | false =>
      have e : r = pairedLabel j a := by simpa [Matches, hb, j] using hm
      exact (separated a (cell x) j (e.symm.trans hr)).elim
    | true =>
      have e : r = labels j := by simpa [Matches, hb, j] using hm
      have h := positive_injective (e.symm.trans hr)
      have hh : b.val = (cell x).val := congrArg (fun i : Head => i.val) h
      exact Prod.ext (Fin.ext hh) rfl
  · have h : ∀ i : Head, r ≠ labels i ∧ r ≠ pairedLabel i a := by
      simpa [Matches, hb] using hm
    exact ((h (cell x)).1 hr).elim

private theorem positive_mass_attained {m : ℕ} (f : Rule m) (x : FlipPattern) (y : Payload)
    (hy : (observedLaw f).mass x y ≠ 0) : ∃ h, f x h = y := by
  classical
  by_contra! h
  exact hy (by simp [observedLaw, Decoder.ofHidden, h])

private theorem upper_of_matches {m : ℕ} (a : Fin 5) (f : Rule m)
    (hm : ∀ x h, Matches a (f x h).1 (f x h).2)
    (hcut : ∀ i, (16/5 : ℚ) ≤ expectation uniform (observedLaw f)
      (fun x y => (Exclusions.exterior 1 (chosenCut i) (graphWord x) y.1 : ℚ))) :
    actualMeanHalfRange f ≤ 2/5 := by
  apply checked_physical_upper a f _ _ hcut
  · intro x h _ hr
    exact reference_of_matches a x _ _ (hm x h) hr
  · intro x r b hmass _
    obtain ⟨h, he⟩ := positive_mass_attained f x _ hmass
    have hvalid := hm x h
    rw [he] at hvalid
    simpa [Matches, b.isLt] using hvalid

noncomputable def ruleOfDecoder {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (outsideSign : FlipPattern → Word m → Bool) : Rule m :=
  fun x h => (choose x h, decodeMode a (choose x h) (outsideSign x h))

def actualExterior {m : ℕ} (choose : FlipPattern → Word m → Label) (i : Head) : ℚ :=
  average fun x h => (Exclusions.exterior 1 (chosenCut i) (graphWord x) (choose x h) : ℚ)

/-- Every choice of the full four-bit decoder and every assignment of
the outside signs obeys the local upper bound on each of these five
normals if the five designated exterior cuts are at least 16/5. -/
theorem upper_for_every_decoder {m : ℕ} (a : Fin 5) (choose : FlipPattern → Word m → Label)
    (outsideSign : FlipPattern → Word m → Bool)
    (hcut : ∀ i, 16/5 ≤ actualExterior choose i) :
    actualMeanHalfRange (ruleOfDecoder a choose outsideSign) ≤ 2/5 := by
  apply upper_of_matches a _ (fun x h => decode_matches a (choose x h) (outsideSign x h))
  intro i
  rw [observedLaw, expectation_ofHidden]
  exact hcut i

end Levine.FiveHats.Distinct
