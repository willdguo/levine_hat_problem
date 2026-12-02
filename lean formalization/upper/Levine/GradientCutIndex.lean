import Levine.GradientMask
import Levine.GraphicMinorCodes

/-! Enumerate the physical cuts by the `2^m` binary coefficient words of
an arbitrary basis. The packed edge mask is the XOR of the selected row
masks. At a systematic pivot the active edge bit is exactly the input
coefficient bit. -/

namespace Levine.GradientCutIndex

open Anchor CutSpace GradientMask QuotientBridge GraphicMinor.Codes
open scoped BigOperators Classical

def cubeIndex (m : ℕ) : Fin (2^m) ≃ Quotient.Cube m :=
  ⟨vector, word, word_vector, vector_word⟩

noncomputable def cuts {m : ℕ} {S : Submodule Bit (Point → Bit)} (b : Module.Basis (Fin m) Bit S) :
    Fin (2^m) ≃ S := (cubeIndex m).trans b.equivFun.symm.toEquiv

private theorem coordinates {m : ℕ} {S : Submodule Bit (Point → Bit)} (b : Module.Basis (Fin m) Bit S)
    (u : Fin (2^m)) (t : Fin m) : b.repr (cuts b u) t = vector u t := by
  change b.equivFun (b.equivFun.symm _) t = _
  rw [LinearEquiv.apply_symm_apply]
  rfl

theorem at_edge {m : ℕ} {S : Submodule Bit (Point → Bit)} (b : Module.Basis (Fin m) Bit S)
    (u : Fin (2^m)) (v : Point) : (cuts b u).val v = ∑ t, (if u.val.testBit t.val then (b t).val v else 0) := by
  let eval : S →ₗ[Bit] Bit := (LinearMap.proj v).comp S.subtype
  have h := congrArg eval (b.sum_repr (cuts b u))
  rw [map_sum] at h
  simpa only [map_smul, coordinates, vector, smul_eq_mul, ite_mul, one_mul, zero_mul, eval,
    LinearMap.comp_apply, Submodule.subtype_apply, LinearMap.proj_apply] using h.symm

theorem at_pivot {m : ℕ} {S : Submodule Bit (Point → Bit)} (b : Module.Basis (Fin m) Bit S)
    (piv : Fin m → Point) (sys : ∀ t a, (b t).val (piv a) = if t=a then 1 else 0)
    (u : Fin (2^m)) (a : Fin m) : bits (cuts b u).val (piv a) = u.val.testBit a.val := by
  change decide ((cuts b u).val (piv a) ≠ 0) = _
  rw [at_edge]
  have eq (t : Fin m) : (if u.val.testBit t.val then (b t).val (piv a) else 0) =
      if t=a then vector u a else 0 := by
    by_cases e : t=a
    · subst t
      simp [sys, vector]
    · simp [sys, e]
  simp only [eq, Finset.sum_ite_eq', Finset.mem_univ, if_true, vector]
  exact (by decide : ∀ z : Bool, decide ((if z then (1 : Bit) else 0) ≠ 0) = z) _

def xorList : List ℕ → ℕ := List.foldr (· ^^^ ·) 0

def rowMask {m : ℕ} (rows : Fin m → ℕ) (u : Fin (2^m)) :=
  xorList (List.ofFn fun t => if u.val.testBit t.val then rows t else 0)

private theorem bits_zero : signBits 0 = 0 := by funext v; simp [signBits, cutBits]

private theorem bits_xor (a b : ℕ) (v : Point) : signBits (a ^^^ b) v = signBits a v + signBits b v := by
  simp only [signBits, cutBits, Nat.testBit_xor]
  exact (by decide : ∀ x y : Bool, (if x != y then (1 : Bit) else 0) =
      (if x then 1 else 0) + (if y then 1 else 0)) _ _

private theorem bits_list (l : List ℕ) (v : Point) : signBits (xorList l) v = (l.map (fun a => signBits a v)).sum := by
  induction l with
  | nil => exact congrFun bits_zero v
  | cons a l ih => exact (bits_xor a (xorList l) v).trans (congrArg (fun x => signBits a v + x) ih)

theorem read_rowMask {m : ℕ} {S : Submodule Bit (Point → Bit)} (b : Module.Basis (Fin m) Bit S)
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val) (u : Fin (2^m)) :
    signBits (rowMask rows u) = (cuts b u).val := by
  funext v
  rw [rowMask, bits_list, List.map_ofFn, List.sum_ofFn, at_edge]
  apply Finset.sum_congr rfl
  intro t _
  cases e : u.val.testBit t.val <;> simp [e, read, bits_zero]

theorem cut_rowMask {m : ℕ} {S : Submodule Bit (Point → Bit)} (b : Module.Basis (Fin m) Bit S)
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val) (u : Fin (2^m)) :
    cutBits (rowMask rows u) = bits (cuts b u).val := by
  rw [← read_rowMask b rows read u]
  funext v
  exact (by decide : ∀ c : Bool, c = decide ((if c then (1 : Bit) else 0)≠0)) _

theorem sum_rows {m : ℕ} {S : Submodule Bit (Point → Bit)} (b : Module.Basis (Fin m) Bit S)
    (rows : Fin m → ℕ) (read : ∀ t, signBits (rows t) = (b t).val) (f : (Point → Bool) → ℤ) :
    (∑ u : Fin (2^m), f (cutBits (rowMask rows u))) = ∑ x : S, f (bits x.val) := by
  simp only [cut_rowMask b rows read]
  exact Equiv.sum_comp (cuts b) (fun x => f (bits x.val))

end Levine.GradientCutIndex
