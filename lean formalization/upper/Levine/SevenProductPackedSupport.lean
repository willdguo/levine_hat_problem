import Levine.SevenProductPacked
import Mathlib.Data.Finset.Lattice.Fold

/-! An independently checked upper for a collection of packed score vectors.
The candidate maximum can be produced by any algorithm. The test checks that
it dominates each vector and verifies the sum of its coefficients. -/

namespace Levine.SevenProduct.Packed

open Finset
open scoped BigOperators

def ones : ℕ → ℕ
  | 0 => 0
  | n+1 => 1+wordBase*ones n

theorem constant (n : ℕ) (k : ℤ) : vector (fun _ : Fin n => k)=k*(ones n:ℤ) := by
  induction n with
  | zero => simp [vector,packed,ones]
  | succ n ih =>
    simp only [vector,List.ofFn_succ,packed,ones,Nat.cast_add,Nat.cast_mul,Nat.cast_one]
    rw [← vector,ih]
    ring

def wordMax (n a b : ℕ) : ℕ :=
  let high := guard n
  let pick := ((((a+high)-b) &&& high) >>> 31)*(wordBase-1)
  (a &&& pick) ||| (b &&& ((wordBase^n-1) ^^^ pick))

def guess {s : ℕ} (n : ℕ) (a : Fin s → ℤ) : ℕ :=
  (List.ofFn a).foldl (fun u v => wordMax n u v.toNat) 0

def check {s : ℕ} (n k proposed : ℕ) (a : Fin s → ℤ) : Bool :=
  decide (proposed<wordBase^n) && ((proposed &&& guard n)==0) &&
    accepted ((k:ℤ)*ones n-proposed) n &&
    (List.finRange s).all (fun i => accepted ((proposed:ℤ)-a i) n)

theorem sum_upper {n s k proposed : ℕ} [NeZero s]
    (a : Fin s → ℤ) (f : Fin n → Fin s → ℤ)
    (hcode : ∀ j, vector (fun i => f i j)=a j)
    (lower : ∀ i j,0≤f i j) (upper : ∀ i j, f i j≤k)
    (smallK : k<marker) (smallTotal : n*k<4294967295)
    (valid : check n k proposed a = true) :
    (∑ i, univ.sup' univ_nonempty (f i)) ≤ (proposed:ℤ)%4294967295 := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,and_assoc] at valid
  obtain ⟨size,guarded,constantOK,bounds⟩ := valid
  let c (i : Fin n) : ℤ := digit proposed i.val
  have nonneg (i : Fin n) : 0≤c i := Int.natCast_nonneg _
  have small (i : Fin n) : c i<marker := by
    change (digit proposed i.val:ℤ)<(marker:ℤ)
    exact_mod_cast digit_small n proposed guarded i
  have eq : vector c=(proposed:ℤ) := decode_vector _ _ size
  have kH : (k:ℤ)<marker := by exact_mod_cast smallK
  have ks : ∀ i : Fin n,c i≤k := by
    apply vector_dominates (fun _ => (k:ℤ)) c
    · intro i
      specialize small i
      specialize nonneg i
      omega
    · rw [eq]
      rwa [constant]
  have all (i : Fin n) (j : Fin s) : f i j≤c i := by
    apply vector_dominates c (fun u => f u j) _ _ i
    · intro w
      change -(marker:ℤ)<c w-f w j ∧ c w-f w j<marker
      have hmin := lower w j
      have hmax := upper w j
      have hs := small w
      have h0 := nonneg w
      omega
    · rw [eq,hcode]
      exact List.all_eq_true.mp bounds j (List.mem_finRange j)
  calc
    _ ≤ ∑ i : Fin n, c i := by
      apply Finset.sum_le_sum
      intro i _
      exact Finset.sup'_le _ _ (fun j _ => all i j)
    _ = _ := sum_digits size (fun i => by
      have z : (digit proposed i.val:ℤ)≤(k:ℤ) := ks i
      exact_mod_cast z) smallTotal

end Levine.SevenProduct.Packed
