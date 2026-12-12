import Levine.GradientLanes
import Levine.GradientSigning

/-! Only selected cuts require signs. At a selected cut the checker ranges
over all possible pivot signs, pruning only when the normalized support or
a necessary column constraint fails. -/
namespace Levine.GradientLanes

open Anchor CutSpace FiniteGame GradientColumn GradientCutIndex GradientMask GradientMixture
open GradientOrientation GradientTransport GraphicGradient QuotientBridge WeightedCuts
open PhysicalBasis GradientSigning SevenProduct.Packed Finset
open scoped BigOperators

set_option maxHeartbeats 1200000

def possible {m : ℕ} (a n : Point → ℕ) (u s : ℕ) (first : Fin m) : Bool :=
  (s &&& u == s) && !s.testBit first.val &&
    (List.finRange 15).all fun j =>
      decide (|GradientColumn.value m (a (numbered j)) (n (numbered j)) u s| ≤ 1)

theorem possible_of_option {m : ℕ} {a n : Point → ℕ} {u : ℕ} {s : Fin (2^m)} {first : Fin m}
    (opt : GradientNative.options a n u s.val (some first)) :
    possible a n u s.val first = true := by
  simp only [possible, Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true', List.all_eq_true,
    decide_eq_true_eq]
  refine ⟨⟨?_, opt.2.1 first rfl⟩, fun j _ => opt.2.2 (numbered j)⟩
  apply Nat.eq_of_testBit_eq
  intro t
  rw [Nat.testBit_and]
  by_cases h : t < m
  · cases ht : s.val.testBit t with
    | false => rfl
    | true => exact Bool.true_and _ |>.trans (opt.1 ⟨t,h⟩ ht)
  · have p : 2^m ≤ (2:ℕ)^t := Nat.pow_le_pow_right (by decide) (le_of_not_gt h)
    rw [Nat.testBit_lt_two_pow (s.isLt.trans_le p), Bool.false_and]

structure Page (m : ℕ) where
  plain : ℕ
  inspect : ℕ
  selected : ℕ → Fin m × ℕ

namespace Page
variable {m k : ℕ} (p : Page m)

def charge (u : ℕ) := (p.plain >>> (11*u)) &&& 2047

def amount (u : ℕ) (i : Fin k) : ℤ :=
  if p.inspect.testBit u then field (p.selected u).2 i else p.charge u

def code (k u : ℕ) : ℤ :=
  if p.inspect.testBit u then (p.selected u).2 else (p.charge u : ℤ) * ones k

def unsignedOK (b : Batch k) (c v : ℕ) :=
  (List.finRange 16).all fun r => decide
    ((List.ofFn fun j : Fin 15 =>
      if (c &&& Quotient.simplexMask r.val).testBit j.val then b.weights j else 0).sum ≤ v)

def check (b : Batch k) (a n : Point → ℕ) (rows : Fin m → ℕ) (u : Fin (2^m)) :=
  let c := rowMask rows u
  if p.inspect.testBit u.val then
    let d := p.selected u.val
    bounded k d.2 && (List.range (2^m)).all fun s =>
      !possible a n u.val s d.1 || tight k d.2 (b.row c (negativeMask m a n u.val s))
  else p.charge u.val ≤ 2048 && unsignedOK b c (p.charge u.val)

theorem encoded {b : Batch k} {a n : Point → ℕ} {rows : Fin m → ℕ} {u : Fin (2^m)}
    (ok : p.check b a n rows u = true) :
    vector (fun i : Fin k => p.amount u.val i) = p.code k u.val ∧
      ∀ i : Fin k, 0 ≤ p.amount u.val i ∧ p.amount u.val i ≤ 2048 := by
  cases h : p.inspect.testBit u.val with
  | false =>
    simp only [check,h,Bool.false_eq_true,if_false,Bool.and_eq_true,decide_eq_true_eq] at ok
    simp only [amount,code,h,Bool.false_eq_true,if_false,constant]
    exact ⟨trivial, fun _ => ⟨Int.natCast_nonneg _, by exact_mod_cast ok.1⟩⟩
  | true =>
    simp only [check,h,if_true,Bool.and_eq_true] at ok
    simp only [amount,code,h,if_true]
    exact fields ok.1

theorem unsigned_at (b : Batch k) (c v : ℕ) (ok : unsignedOK b c v = true) :
    unsigned (physicalWeights b.w) (cutBits c) ≤ v := by
  apply sup'_le
  intro t _
  obtain ⟨r, rfl⟩ := (by decide : ∀ t : Four, ∃ r : Fin 16, pointOfNat r.val=t) t
  have eq : (∑ x, edgeWeight (physicalWeights b.w) x * indicator
      (cutBits c x && member (pointOfNat r.val) x)) = GradientMixture.entry b.w c 0 r := by
    rw [GradientMixture.entry_eq]
    unfold GradientDistance.distance
    apply sum_congr rfl
    intro x _
    simp [member, signBits, cutBits, ne_comm]
  rw [eq]
  have raw := of_decide_eq_true (List.all_eq_true.mp ok r (List.mem_finRange r))
  simp only [List.sum_ofFn] at raw
  simp only [GradientMixture.entry, Nat.zero_xor, cost, b.read]
  exact_mod_cast raw

theorem cap_at (b : Batch k) (a n : Point → ℕ) (rows : Fin m → ℕ) (u : Fin (2^m))
    (ok : p.check b a n rows u = true) (i : Fin k) (piv : Fin m → Point)
    (active : ∀ t, cutBits (rowMask rows u) (piv t) = u.val.testBit t.val) :
    (oriented piv (coeff a n) (CensusOrientation.bitRepresentative (b.labels i))).cap
      (physicalWeights b.w) (cutBits (rowMask rows u)) ≤ p.amount u.val i := by
  cases h : p.inspect.testBit u.val with
  | false =>
    simp only [check,h,Bool.false_eq_true,if_false,Bool.and_eq_true] at ok
    simp only [amount,h,Bool.false_eq_true,if_false]
    exact (GradientScreen.Basis.cap_le_unsigned _ _ _).trans (unsigned_at b _ _ ok.2)
  | true =>
    simp only [check,h,if_true,Bool.and_eq_true] at ok
    simp only [amount,h,if_true]
    apply (GradientMixture.signed_le b.w piv a n _ _ u.val (some (p.selected u.val).1) active).trans
    have nonneg := ((fields ok.1).2 i).1
    apply max_le nonneg
    apply sup'_le
    intro s _
    split_ifs with opt
    · have chk := List.all_eq_true.mp ok.2 s.val (List.mem_range.mpr s.isLt)
      simp only [possible_of_option opt, Bool.not_true, Bool.false_or] at chk
      exact b.signed_at _ _ _ ok.1 chk i
    · exact nonneg

end Page
end Levine.GradientLanes
