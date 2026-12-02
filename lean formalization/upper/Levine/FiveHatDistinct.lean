import Levine.FiveHatDistinctAxes
import Levine.FiveHatExclusionData
import Mathlib.Data.Fin.VecNotation

/-! The five normals 2, 3, 5, 11, and 15 of the second cyclic graph
have distinct projected reference labels. Their five prescribed
exterior cuts give a shared movement budget of one quarter. -/

namespace Levine.FiveHats.Distinct

open scoped BigOperators
open Finset
open Levine.Certificate

abbrev Label := Fin 16
abbrev Mode := Bin × Bool
abbrev Payload := Label × Mode
abbrev Law := Decoder FlipPattern Payload ℚ

def labels (b : Head) : Label := ![0, 12, 6, 8, 1] b

def referenceLabel (x : FlipPattern) : Label := labels (cell x)

def active (x : FlipPattern) (r : Label) : Prop :=
  referenceCell true x < 5 ∧ r ≠ referenceLabel x

instance (x : FlipPattern) (r : Label) : Decidable (active x r) :=
  inferInstanceAs (Decidable (_ ∧ _))

def moveMass (p : Law) (m : Move) : ℚ :=
  (1 / 32) * ∑ r, if active m.1 r then p.mass m.1 (r, m.2) else 0

theorem moveMass_nonneg (p : Law) (m : Move) : 0 ≤ moveMass p m := by
  apply mul_nonneg (by norm_num : (0 : ℚ) ≤ 1 / 32)
  exact Finset.sum_nonneg fun r _ => by by_cases h : active m.1 r <;> simp [h, p.nonneg]

def modeCost (x : FlipPattern) (y : Payload) : ℤ :=
  if active x y.1 then rate (x, y.2) else 0

def uniform (_ : FlipPattern) : ℚ := 1 / 32

/-- Integrating any movement coefficient against the move masses is
the same as summing that coefficient over the active decoded labels. -/
theorem sum_moveMass (p : Law) (u : Move → ℚ) :
    ∑ m, u m * moveMass p m =
      expectation uniform p (fun x y => if active x y.1 then u (x, y.2) else 0) := by
  unfold expectation
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro x _
  simp_rw [moveMass, ← mul_assoc, mul_comm (u _) (1 / 32), mul_assoc,
    ← Finset.mul_sum]
  congr 1
  conv_rhs => rw [Fintype.sum_prod_type_right]
  apply sum_congr rfl
  intro mode _
  rw [Finset.mul_sum]
  apply sum_congr rfl
  intro r _
  by_cases h : active x r <;> simp [h, mul_comm]

theorem total_cost (p : Law) :
    ∑ m, (rate m : ℚ) * moveMass p m =
      expectation uniform p (fun x y => (modeCost x y : ℚ)) := by
  simpa [modeCost] using sum_moveMass p (fun m => (rate m : ℚ))

/-- A pointwise loss on each decoded word pays for the full movement
of its conditional probability. Zero-mass payloads may be arbitrary. -/
theorem price_of_gaps (p : Law) (score : FlipPattern → Label → ℤ)
    (hbase : (∑ x, score x (referenceLabel x)) = 520)
    (hscore : 16 ≤ expectation uniform p (fun x y => (score x y.1 : ℚ)))
    (hgap : ∀ x y, p.mass x y ≠ 0 →
      modeCost x y ≤ score x (referenceLabel x) - score x y.1) :
    ∑ m, (rate m : ℚ) * moveMass p m ≤ 1 / 4 := by
  have hdom :
      expectation uniform p (fun x y => (modeCost x y : ℚ)) +
          expectation uniform p (fun x y => (score x y.1 : ℚ)) ≤
        expectation uniform p (fun x _ => (score x (referenceLabel x) : ℚ)) := by
    rw [← expectation_add]
    unfold expectation
    apply sum_le_sum
    intro x _
    apply mul_le_mul_of_nonneg_left _ (by norm_num [uniform])
    apply sum_le_sum
    intro y _
    by_cases hz : p.mass x y = 0
    · simp [hz]
    · apply mul_le_mul_of_nonneg_left _ (p.nonneg x y)
      change (modeCost x y : ℚ) + (score x y.1 : ℚ) ≤ (score x (referenceLabel x) : ℚ)
      exact_mod_cast (le_sub_iff_add_le.mp (hgap x y hz))
  rw [expectation_left] at hdom
  have htotal : (∑ x, uniform x * (score x (referenceLabel x) : ℚ)) = 65/4 := by
    simp only [uniform, ← Finset.mul_sum, ← Int.cast_sum, hbase]
    norm_num
  rw [htotal] at hdom
  rw [total_cost]
  linarith


/-- The actual exterior cuts use the original five graph vertices.
These cyclic coordinates are the order (0,4,1,3,2) in its chart. -/
def graphWord (x : FlipPattern) : FlipPattern :=
  (#[0, 4, 8, 12, 2, 6, 10, 14, 16, 20, 24, 28, 18, 22, 26, 30, 1, 5, 9, 13, 3, 7, 11, 15, 17, 21, 25, 29, 19, 23, 27, 31] : Array FlipPattern)[x.val]!

def chosenCut (i : Head) : Exclusions.Slot := ![0,8,9,11,13] i

def rawScore (x : FlipPattern) (r : Label) : ℤ :=
  ∑ i, Exclusions.exterior 1 (chosenCut i) (graphWord x) r

private def scoreCoefficients (r : Label) : Array ℤ :=
  match r.val with
  | 0 => #[16, -4, 4, 0, -16]
  | 1 => #[-16, 0, 16, 4, -4]
  | 2 => #[0, -4, 4, 4, -4]
  | 3 => #[0, 0, 0, 0, 0]
  | 4 => #[8, -8, 4, -4, 0]
  | 5 => #[-8, 4, 0, 8, -4]
  | 6 => #[0, 16, -4, -16, 4]
  | 7 => #[0, -4, 8, 4, -8]
  | 8 => #[-4, 4, -16, 16, 0]
  | 9 => #[4, 0, -4, -4, 4]
  | 10 => #[-4, 4, 0, 4, -4]
  | 11 => #[4, 0, -4, -8, 8]
  | 12 => #[4, -16, 0, -4, 16]
  | 13 => #[-4, 4, -4, 0, 4]
  | 14 => #[-4, 8, -8, 0, 4]
  | _ => #[4, -4, 4, -4, 0]

private def fastScore (x : FlipPattern) (r : Label) : ℤ :=
  ∑ i : Head, (scoreCoefficients r)[i.val]! * Exclusions.bit (graphWord x) i


def originalToCycle (j : Head) : Head := ![0,2,4,3,1] j

theorem graphWord_correct : ∀ x j,
    2 * Exclusions.bit (graphWord x) j - 1 = wordSign x (originalToCycle j) := by decide +kernel

private def slotWeight (v : Exclusions.Slot) : ℤ :=
  (#[2,2,4,2,4,2,4,4,4,2,2,2,2,2,2] : Array ℤ)[v.val]!

private def entry (x : FlipPattern) (r : Label) (v : Exclusions.Slot) : ℤ :=
  let e := Exclusions.edge 1 v
  (Exclusions.bit (graphWord x) e.1 - Exclusions.bit (graphWord x) e.2) * Exclusions.phase r v

private theorem weights_checked : ∀ v : Exclusions.Slot,
    (∑ i : Head, if SevenHat.oddDot ((chosenCut i).val + 1) (v.val + 1) then (1 : ℤ) else 0)
    = slotWeight v := by decide +kernel

private theorem raw_aggregate (x : FlipPattern) (r : Label) :
    rawScore x r = ∑ v, slotWeight v * entry x r v := by
  have h := sum_exterior_weights (fun _ : Head => (1 : ℤ))
    (fun i : Head => fun v : Exclusions.Slot => SevenHat.oddDot ((chosenCut i).val+1) (v.val+1))
    (entry x r)
  simpa only [one_mul, weights_checked, rawScore, Exclusions.exterior, entry] using h

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem expanded_checked : ∀ (x : FlipPattern) (r : Label),
    (∑ v, slotWeight v * entry x r v) = fastScore x r := by
  intro x
  fin_cases x <;> decide +kernel

private theorem raw_fast (x : FlipPattern) (r : Label) : rawScore x r = fastScore x r :=
  (raw_aggregate x r).trans (expanded_checked x r)

def fiveNormal (a : Fin 5) : Label := ![2,3,5,11,15] a

def pairedLabel (b : Head) (a : Fin 5) : Label :=
  ⟨(labels b).val ^^^ (fiveNormal a).val, Nat.xor_lt_two_pow
    (show (labels b).val < 2^4 from (labels b).isLt)
    (show (fiveNormal a).val < 2^4 from (fiveNormal a).isLt)⟩

/-- The only elevated charge is the negative copy of this named bin.
Consistency at these bins alone implies the common price bound. -/
def Consistent (a : Fin 5) (p : Law) : Prop :=
  ∀ x r (b : Head), p.mass x (r, ⟨b.val, Nat.lt_trans b.isLt (by decide)⟩, false) ≠ 0 →
    b.val = exceptionalBin x → r = pairedLabel b a


private theorem exceptional_is_head : ∀ x,
    referenceCell true x < 5 → exceptionalBin x < 5 := by decide +kernel

private theorem gaps_pay (a : Fin 5) (p : Law) (hc : Consistent a p)
    (score : FlipPattern → Label → ℤ)
    (hbest : ∀ x r, 0 ≤ score x (referenceLabel x) - score x r)
    (hlow : ∀ x r, active x r → 4 ≤ score x (referenceLabel x) - score x r)
    (hhigh : ∀ x (b : Head), active x (pairedLabel b a) → b.val = exceptionalBin x →
      8 ≤ score x (referenceLabel x) - score x (pairedLabel b a)) :
    ∀ x y, p.mass x y ≠ 0 →
      modeCost x y ≤ score x (referenceLabel x) - score x y.1 := by
  intro x ⟨r, b, sg⟩ hm
  by_cases ha : active x r
  · simp only [modeCost, ha, ↓reduceIte]
    cases sg with
    | true => simpa [rate] using hlow x r ha
    | false =>
      by_cases hb : b.val = exceptionalBin x
      · let i : Head := ⟨b.val, hb ▸ exceptional_is_head x ha.1⟩
        have hi : i.val = exceptionalBin x := hb
        have hr := hc x r i (by simpa [i] using hm) hi
        rw [hr] at ha ⊢
        simpa [rate, hb] using hhigh x i ha hi
      · simpa [rate, hb] using hlow x r ha
  · simpa [modeCost, ha] using hbest x r

private theorem score_from_cuts (p : Law) (hcut : ∀ i,
    (16 / 5 : ℚ) ≤ expectation uniform p
      (fun x y => (Exclusions.exterior 1 (chosenCut i) (graphWord x) y.1 : ℚ))) :
    16 ≤ expectation uniform p (fun x y => (rawScore x y.1 : ℚ)) := by
  calc
    (16 : ℚ) = ∑ _ : Head, (16 / 5 : ℚ) := by norm_num
    _ ≤ ∑ i : Head, expectation uniform p
        (fun x y => (Exclusions.exterior 1 (chosenCut i) (graphWord x) y.1 : ℚ)) :=
      sum_le_sum fun i _ => hcut i
    _ = _ := by
      rw [← expectation_sum]
      simp [rawScore]


set_option maxHeartbeats 0 in
private theorem reference_total : (∑ x, fastScore x (referenceLabel x)) = 520 := by decide +kernel

set_option maxHeartbeats 0 in
private theorem basic_gaps : ∀ x r,
    (if active x r then (4 : ℤ) else 0) ≤ fastScore x (referenceLabel x) - fastScore x r := by
  intro x
  fin_cases x <;> decide +kernel

set_option maxHeartbeats 0 in
private theorem exceptional_gaps : ∀ a x (b : Head),
    active x (pairedLabel b a) → b.val = exceptionalBin x →
    8 ≤ fastScore x (referenceLabel x) - fastScore x (pairedLabel b a) := by
  intro a
  fin_cases a <;> decide +kernel

/-- All five distinct projections of the second cyclic chart satisfy
the local upper bound. Only their five named exterior cuts are needed. -/
theorem checked_distinct_upper (a : Fin 5) (p : Law) (hc : Consistent a p)
    (hcut : ∀ i, (16 / 5 : ℚ) ≤ expectation uniform p
      (fun x y => (Exclusions.exterior 1 (chosenCut i) (graphWord x) y.1 : ℚ))) :
    data.meanHalfRange (moveMass p) ≤ 2 / 5 := by
  apply distinct_mean_bound _ (moveMass_nonneg p)
  apply price_of_gaps p rawScore
  · simpa only [raw_fast] using reference_total
  · exact score_from_cuts p hcut
  · apply gaps_pay a p hc
    · intro x r
      rw [raw_fast, raw_fast]
      have h0 : (0 : ℤ) ≤ (if active x r then 4 else 0) := by split <;> decide
      exact h0.trans (basic_gaps x r)
    · intro x r ha
      simpa only [raw_fast, ha, ↓reduceIte] using basic_gaps x r
    · intro x b ha hb
      simpa only [raw_fast] using exceptional_gaps a x b ha hb

end Levine.FiveHats.Distinct
