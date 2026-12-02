import Levine.GradientNative
import Levine.Quotient.CensusPacked

/-! A Boolean plane holds one bit for each orientation. Comparing two
unsigned integers on every orientation at once requires a mask for
the current comparison. A new pair of equal bits keeps the old answer;
a pair of unequal bits decides the answer at the new, higher place.
This gives pointwise maxima, addition, XOR translations, and a single
threshold check for all 1,024 native orientations. -/

namespace Levine.GradientPacked

open CutSpace (Point)
open Anchor FiniteGame GradientCutIndex GradientMask QuotientBridge
open SpaceCensus SpaceCensus.Packed
open scoped BigOperators

set_option maxRecDepth 8192
set_option exponentiation.threshold 4096

abbrev Planes := List ℕ

def code (z : Fin 1024) : Code := ⟨z.val, by omega⟩

def pad (l : Planes) (n : ℕ) := l ++ List.replicate (n-l.length) 0

private theorem pad_value (l : Planes) (n : ℕ) (w : Code) : value (pad l n) w = value l w := by
  have h (k : ℕ) : value (List.replicate k 0) w = 0 := by
    induction k with
    | zero => rfl
    | succ k ih => simp [List.replicate_succ, value, bitVal, ih]
  have h' (t : Planes) (k : ℕ) : value (t ++ List.replicate k 0) w = value t w := by
    induction t with
    | nil => simpa [value] using h k
    | cons x xs ih => simp only [List.cons_append, value, ih]
  exact h' l _

private theorem pad_length (l : Planes) (n : ℕ) (h : l.length ≤ n) : (pad l n).length = n := by
  simp [pad]; omega

def plus (a b : Planes) : Planes :=
  let n := max a.length b.length
  addPlanes (pad a n) (pad b n) 0

theorem plus_value (a b : Planes) (w : Code) : value (plus a b) w = value a w + value b w := by
  unfold plus
  rw [add_value, pad_value, pad_value]
  · simp [bitVal]
  · rw [pad_length _ _ (le_max_left _ _), pad_length _ _ (le_max_right _ _)]

def lessAux : Planes → Planes → ℕ → ℕ
  | [], [], c => c
  | x::xs, y::ys, c => lessAux xs ys (((fullMask ^^^ x) &&& y) ||| ((fullMask ^^^ (x ^^^ y)) &&& c))
  | _, _, _ => 0

private theorem less_bit (a b : Planes) (c : ℕ) (w : Code) (h : a.length=b.length) :
    (lessAux a b c).testBit w.val = true ↔
      value a w < value b w ∨ value a w=value b w ∧ c.testBit w.val=true := by
  induction a generalizing b c with
  | nil => cases b <;> simp_all [lessAux,value]
  | cons x xs ih =>
    cases b with
    | nil => simp at h
    | cons y ys =>
      have hl : xs.length=ys.length := by simpa using h
      rw [lessAux, ih _ _ hl]
      cases hx : x.testBit w.val <;> cases hy : y.testBit w.val <;> cases hc : c.testBit w.val <;>
        simp [value, bitVal, hx, hy, hc, Nat.testBit_xor, at_fullMask] <;> omega

def select (m : ℕ) : Planes → Planes → Planes
  | x::xs, y::ys => ((y &&& m) ||| (x &&& (fullMask ^^^ m))) :: select m xs ys
  | _, _ => []

private theorem selected (m : ℕ) (a b : Planes) (w : Code) (hl : a.length=b.length) :
    value (select m a b) w = if m.testBit w.val then value b w else value a w := by
  induction a generalizing b with
  | nil => cases b <;> simp_all [value,select]
  | cons x xs ih =>
    cases b with
    | nil => simp at hl
    | cons y ys =>
      have h : xs.length=ys.length := by simpa using hl
      cases hc : m.testBit w.val <;> simp [select,value,ih _ h,hc,Nat.testBit_xor,at_fullMask]

def maximum (a b : Planes) : Planes :=
  let n := max a.length b.length
  let x := pad a n
  let y := pad b n
  select (lessAux x y 0) x y

theorem maximum_value (a b : Planes) (w : Code) : value (maximum a b) w = max (value a w) (value b w) := by
  let n := max a.length b.length
  have hl : (pad a n).length = (pad b n).length :=
    (pad_length a n (le_max_left ..)).trans (pad_length b n (le_max_right ..)).symm
  have h : (lessAux (pad a n) (pad b n) 0).testBit w.val = true ↔ value a w < value b w := by
    simpa only [pad_value, Nat.zero_testBit, Bool.false_eq_true, and_false, or_false] using
      less_bit (pad a n) (pad b n) 0 w hl
  change value (select _ (pad a n) (pad b n)) w = _
  rw [selected _ _ _ _ hl, pad_value, pad_value]
  split_ifs with hh
  · exact (max_eq_right (h.mp hh).le).symm
  · exact (max_eq_left (le_of_not_gt fun z => hh (h.mpr z))).symm

def maxima (xs : List Planes) : Planes := xs.foldr maximum []

theorem mem_le_maxima (xs : List Planes) (a : Planes) (ha : a ∈ xs) (w : Code) :
    value a w ≤ value (maxima xs) w := by
  induction xs with
  | nil => simp at ha
  | cons x xs ih =>
    change _ ≤ value (maximum x (maxima xs)) w
    rw [maximum_value]
    rcases List.mem_cons.mp ha with rfl | h
    · exact le_max_left _ _
    · exact (ih h).trans (le_max_right ..)

def shiftedMaximum (table : Planes) (keys : List Code) := maxima (keys.map fun k => table.map (shift k))

theorem translated_le (table : Planes) (keys : List Code) {k : Code} (hk : k ∈ keys) (w : Code) :
    value table (wordXor w k) ≤ value (shiftedMaximum table keys) w := by
  rw [← value_shift]
  unfold shiftedMaximum
  exact mem_le_maxima (keys.map fun t => table.map (shift t)) (table.map (shift k))
    (List.mem_map_of_mem hk) w

def total (xs : List Planes) := xs.foldr plus []

theorem total_value (xs : List Planes) (w : Code) : value (total xs) w = (xs.map (fun x => value x w)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact (plus_value x (total xs) w).trans (congrArg (value x w + ·) ih)

def nativeMask : ℕ := 2^1024-1

def passes (xs : Planes) (limit : ℕ) := (below xs (limit+1) &&& nativeMask) == nativeMask

theorem passes_at (xs : Planes) (limit : ℕ) (ok : passes xs limit = true) (z : Fin 1024) :
    value xs (code z) ≤ limit := by
  have eq := congrArg (fun b : ℕ => b.testBit z.val) (beq_iff_eq.mp ok)
  have hz : nativeMask.testBit z.val = true := (Nat.testBit_two_pow_sub_one 1024 z.val).trans (decide_eq_true z.isLt)
  simp only [Nat.testBit_and, hz, Bool.and_true] at eq
  exact Nat.le_of_lt_succ ((below_spec xs (limit+1) (code z)).mp eq)

/-- An upper estimate for each cut, packed over all numerical orientations,
can certify the complete uniform-price inequality in one comparison. -/
theorem uniform_rejects {N m : ℕ} (i j : Point → Fin N) (piv : Fin m → Point)
    (b : Module.Basis (Fin m) Bit (LinearMap.range (cutMap i j)))
    (sys : ∀ t k, (b t).val (piv k) = if t=k then 1 else 0)
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val)
    {I : Type*} (q : I → GraphicGradient.Cycle (fun t => (b t).val)) (full : GraphicGradient.Spans q)
    (a n : Point → ℕ) (support : ∀ t v, |GradientColumn.coeff a n t v| = GradientBasis.level ((b t).val v))
    (tested : ∀ h, (q h).product (GradientColumn.coeff a n) = (-1)^(q h).size)
    (first : Fin (2^m) → Option (Fin m)) (inspected : Fin (2^m) → Bool) (upper : Fin (2^m) → Planes)
    (covers : ∀ z u, (if inspected u then
        GradientNative.signedBound .all a n (pack (CensusOrientation.bitRepresentative z)) (rowMask rows u) u.val (first u)
      else GradientNative.unsignedBound .all (rowMask rows u)) ≤ 8*(value (upper u) (code z) : ℤ))
    (ok : passes (total (List.ofFn upper)) (6*2^m) = true)
    (f : Word N → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  apply GradientNative.rejects_space i j piv b sys rows read q full a n support tested (fun _ => .all) first
    (fun _ => inspected) _ f
  intro z
  have h := passes_at _ _ ok z
  rw [total_value, List.map_ofFn, List.sum_ofFn] at h
  have h' : (∑ u, (value (upper u) (code z) : ℤ)) ≤ 6*(2^m : ℕ) := by exact_mod_cast h
  have bounds := Finset.sum_le_sum (s:=Finset.univ) (fun u _ => covers z u)
  rw [←Finset.mul_sum] at bounds
  change 5*_ ≤ 16*(2^m : ℕ)*(15 : ℤ)
  linarith

end Levine.GradientPacked
