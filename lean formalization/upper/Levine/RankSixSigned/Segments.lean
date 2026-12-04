import Levine.RankSixSigned.Numeric
import Mathlib.Tactic.Eval

/-! A checkpoint stores the ten-bit orientation table after a consecutive
group of local words. Only the additions within one group need to reduce in
the kernel. The induction below joins the groups using every word exactly once. -/
namespace Levine.RankSixSigned

set_option maxRecDepth 16384
set_option exponentiation.threshold 4096

open LowSigned GradientPacked SpaceCensus.Packed
open private read_eq from Levine.LowSignedBrackets

def word (r : Input) (x : ℕ) := r.width ⟨x % 2^r.layout.count,
  Nat.mod_lt _ (Nat.two_pow_pos _)⟩

def step (r : Input) (size k : ℕ) (states : Array (List ℕ)) : Bool :=
  (((List.range' (size*k) size).map (word r)).foldr GraphPlanes.plus states[k]!) ==
    states[k+1]!

/-- Compute suggested checkpoints in the interpreter. Every transition and the
last cap are verified again by the kernel via `checked_of_steps`. -/
def checkpoints (r : Input) (size steps : ℕ) : Array (List ℕ) :=
  (List.range steps).foldl (fun states k =>
    let terms := (List.range' (size*k) size).map (word r)
    states.push (terms.foldr GraphPlanes.plus states.back!)) #[[]]

private theorem fold_value (z : Fin 1024) (xs : List (List ℕ)) (start : List ℕ) :
    value (xs.foldr GraphPlanes.plus start) (code z) =
    (xs.map (fun a => value a (code z))).sum + value start (code z) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.foldr_cons, List.map_cons, List.sum_cons]
    rw [← read_eq _ z, GraphPlanes.read_plus, read_eq _ z, read_eq _ z, ih, Nat.add_assoc]

private theorem from_indices {n : ℕ} (hn : 0 < n) (f : Fin n → ℕ) :
    ((List.range' 0 n).map (fun j => f ⟨j%n, Nat.mod_lt _ hn⟩)).sum = (List.ofFn f).sum := by
  rw [← List.range_eq_range', ← List.map_coe_finRange n, List.ofFn_eq_map, List.map_map]
  apply congrArg List.sum
  apply List.map_congr_left
  intro a _
  exact congrArg f (Fin.ext (Nat.mod_eq_of_lt a.isLt))

private theorem all_values (r : Input) (z : Fin 1024) :
    ((List.range' 0 (2^r.layout.count)).map (fun j => value (word r j) (code z))).sum =
      value r.total (code z) := by
  rw [r.value_total, List.map_ofFn]
  exact from_indices (Nat.two_pow_pos _) (fun a => value (r.width a) (code z))

theorem checked_of_steps (r : Input) (size steps : ℕ) (states : Array (List ℕ))
    (count : size*steps = 2^r.layout.count) (zero : states[0]! = [])
    (tags : (List.finRange (2^r.layout.count)).all
      (fun x => (bank r.tags[x.val]!).cut == r.layout.cutAt x.val) = true)
    (success : (List.range steps).all (fun k => step r size k states) = true)
    (cap : (((below states[steps]! (6*2^r.layout.count+1) ||| 2^r.survivor.val) &&&
      nativeMask) == nativeMask) = true) : r.check = true := by
  apply Bool.and_eq_true_iff.mpr
  refine ⟨tags, beq_iff_eq.mpr ?_⟩
  have cumulative (z : Fin 1024) (k : ℕ) (hk : k ≤ steps) :
      value states[k]! (code z) =
        ((List.range' 0 (size*k)).map (fun j => value (word r j) (code z))).sum := by
    induction k with
    | zero => simp [zero, value]
    | succ k ih =>
      have prior := ih (by omega)
      have one := beq_iff_eq.mp (List.all_eq_true.mp success k (List.mem_range.mpr (by omega)))
      change ((List.range' (size*k) size).map (word r)).foldr GraphPlanes.plus states[k]! =
        states[k+1]! at one
      rw [← one, fold_value, prior, Nat.mul_succ, ← List.range'_append_1 (s := 0) (m := size*k) (n := size), List.map_append,
        List.sum_append, List.map_map]
      simp [Function.comp_def, Nat.add_comm]
  have finalValue (z : Fin 1024) : value states[steps]! (code z) = value r.total (code z) := by
    have h := cumulative z steps (le_refl _)
    rw [count, all_values] at h
    exact h
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases hj : j < 1024
  · let z : Fin 1024 := ⟨j, hj⟩
    have eq : (below r.total (6*2^r.layout.count+1)).testBit j =
        (below states[steps]! (6*2^r.layout.count+1)).testBit j := by
      change (below _ _).testBit (code z).val = (below _ _).testBit (code z).val
      apply Bool.eq_iff_iff.mpr
      rw [below_spec, below_spec, finalValue]
    have h := congrArg (fun m : ℕ => m.testBit j) (beq_iff_eq.mp cap)
    simpa only [Nat.testBit_and, Nat.testBit_or, eq] using h
  · have h : nativeMask.testBit j = false :=
      (Nat.testBit_two_pow_sub_one 1024 j).trans (decide_eq_false hj)
    simp [Nat.testBit_and, h]

end Levine.RankSixSigned
