import Levine.ChartWalshSection
import Levine.PolarBatchProof

/-! Check a linear combination of endpoint equations by collecting the
coefficients in a single pass. The coefficient at each vertex word is
a set of at most fifteen edges, so it fits in a sixteen-bit field. -/
namespace Levine.LocalDoubleCut.Polar.Packed

open Anchor PhysicalCutMasks Batch
open private piece literal coefficient from Levine.LocalDoublePolar
open private lane_xor lane_zero from Levine.PolarBatchProof
open private force force_eq from Levine.ChartWalshSparse

variable {s r : ℕ}

private theorem get (j k v : ℕ) (small : v < 2^16) :
    lane 4 k (v <<< (16*j)) = if j=k then v else 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 16
  · have high : i < 2^4 := hi
    rw [read_lane _ _ _ high, show (2:ℕ)^4=16 by decide, Nat.testBit_shiftLeft]
    rcases lt_trichotomy j k with a|a|a
    · rw [if_neg a.ne, Nat.testBit_lt_two_pow
        (small.trans_le (Nat.pow_le_pow_right (by decide) (by omega : 16 ≤ 16*k+i-16*j)))]
      simp
    · subst j
      simp
    · rw [if_neg a.ne', decide_eq_false (by omega : ¬16*j ≤ 16*k+i)]
      simp
  · have hbound : lane 4 k (v <<< (16*j)) < 2^i :=
      (Nat.mod_lt _ (by positivity : (0:ℕ) < 2^(2^4))).trans_le
        (Nat.pow_le_pow_right (by decide) (by omega : 16 ≤ i))
    rw [Nat.testBit_lt_two_pow hbound]
    split
    · exact (Nat.testBit_lt_two_pow
        (small.trans_le (Nat.pow_le_pow_right (by decide) (by omega : 16 ≤ i)))).symm
    · simp

private def collect (cuts : Fin s → ℕ) : List (Equation s) → ℕ
  | [] => 0
  | e :: es =>
    (((e.cycle &&& cuts e.right) <<< (16*e.left.val)) ^^^
      ((e.cycle &&& cuts e.left) <<< (16*e.right.val))) ^^^ collect cuts es

private theorem collect_eq (cuts : Fin s → ℕ) (small : ∀ j, cuts j < 2^16)
    (es : List (Equation s)) (a : Fin s) :
    lane 4 a.val (collect cuts es) = coefficient cuts es a := by
  induction es with
  | nil => simp [collect, coefficient]
  | cons e es ih =>
    rw [collect, lane_xor, lane_xor, ih, coefficient, piece,
      get _ _ _ (Nat.and_le_right.trans_lt (small _)),
      get _ _ _ (Nat.and_le_right.trans_lt (small _))]
    simp only [Fin.val_inj]

private theorem literals (cuts : Fin s → ℕ) (es : List (Equation s)) :
    parity (terms cuts es) = (es.map (literal cuts)).sum := by
  induction es with
  | nil => simp [terms, read_parity, GradientMask.signBits, GradientMask.cutBits]
  | cons e es ih =>
    rw [terms, parity_xor, ih, List.map_cons, List.sum_cons]
    rfl

def check (cuts : Fin s → ℕ) (dual : ℕ → Bool) (targets : Fin s → ℕ)
    (es : List (Equation s)) :=
  es.all (fun e => dual e.cycle) &&
  (parity (terms cuts es) == (1 : Bit)) &&
  force (collect cuts es) fun p => (List.finRange s).all fun a => lane 4 a.val p == targets a

theorem check_eq (cuts : Fin s → ℕ) (small : ∀ j, cuts j < 2^16) (dual : ℕ → Bool)
    (targets : Fin s → ℕ) (es : List (Equation s)) :
    check cuts dual targets es = conflict cuts dual targets es := by
  simp only [check, conflict, force_eq, collect_eq cuts small, literals]

end Levine.LocalDoubleCut.Polar.Packed

namespace Levine.ChartWalshPrice.Adaptive.Pivot

open PhysicalCutMasks LocalDoubleCut.Polar GraphCutSpan
open private testRelation contribution from Levine.LocalDoublePolarLinear
open private sectionPaid total countBits from Levine.ChartWalshSection

variable {r k : ℕ}

open MarkedCutTable

private def lightForces (c d loss : ℕ) :=
  decide (loss ≤ 2) && (List.finRange 16).all fun t =>
    let s := Quotient.simplexMask t.val
    let h := c &&& s
    (population (d &&& s) % 2 == 0) &&
    (decide (population h + loss ≤ peak c) || ((d &&& h) == d))

private theorem pop_eq (x : ℕ) (a : Fin 16) :
    population (x &&& Quotient.simplexMask a.val) = Quotient.pop15 (x &&& Quotient.simplexMask a.val) := by
  have small : ∀ i : Fin 16, Quotient.simplexMask i.val < 32768 := by decide +kernel
  exact beq_iff_eq.mp (Bool.and_eq_true_iff.mp
    (all_words _ (Nat.zero_le _) (Nat.and_le_right.trans_lt (small a)))).1

private theorem bit_eq (n : ℕ) : (n % 2 == 0) = ((n : Anchor.Bit) == 0) := by
  apply Bool.eq_iff_iff.mpr
  rw [beq_iff_eq, beq_iff_eq]
  exact Nat.dvd_iff_mod_eq_zero.symm.trans (ZMod.natCast_eq_zero_iff n 2).symm

private theorem forces_eq : lightForces = forces := by
  funext c d l
  simp only [lightForces, forces, pop_eq, bit_eq, parity]

private def packedValid (k m : ℕ) (w : LinearGroup r) :=
  let g := w.data
  let cuts := cachedField k ∘ g.address
  (w.relations.all (testRelation cuts) &&
    Packed.check cuts (dual r k m) (fun a => g.target a ^^^ contribution w.relations a)
      g.equations) &&
  (List.finRange g.size).all fun z =>
    let x := g.address z
    m.testBit x.val && ((g.target z == 0) ||
      (g.support.testBit x.val && lightForces (cachedField k x) (g.target z) g.loss))

private theorem valid_eq (m : ℕ) :
    packedValid (r:=r) k m = linearValid k m := by
  funext w
  have small (a : Fin w.data.size) : (cachedField k ∘ w.data.address) a < 2^16 :=
    (Nat.mod_lt _ (by decide : (0:ℕ) < 2^15)).trans (by decide)
  simp only [packedValid, linearValid, Packed.check_eq _ small, forces_eq]

private def packedPaid (p : Peaks) (k m : ℕ) (gs : List (LinearGroup r)) :=
  gs.all (packedValid k m) && distinct (gs.map LinearGroup.data) 0 &&
    decide ((total r m p : ℤ) - 6 * (countBits r m : ℤ) ≤
      (((gs.map LinearGroup.data).map LocalDoubleCut.Polar.Group.loss).sum : ℤ))

def packedCheck (p : Peaks) (k : ℕ) (xs : Array (List (LinearGroup r))) (a m : ℕ) :=
  xs[a]?.any (packedPaid p k m)

theorem packed_safe (patterns : Patterns r) (p : Peaks) (read : peakTable r k p = true)
    (xs : Array (List (LinearGroup r))) : Spaces.Safe r k (packedCheck p k xs) := by
  have eq (m : ℕ) : packedPaid (r:=r) p k m = sectionPaid p k m := by
    funext gs
    simp only [packedPaid, sectionPaid, valid_eq]
  have same : packedCheck p k xs = sectionCheck p k xs := by
    funext a m
    rw [packedCheck, sectionCheck, eq]
  rw [same]
  exact @section_safe r k patterns p read xs

end Levine.ChartWalshPrice.Adaptive.Pivot
