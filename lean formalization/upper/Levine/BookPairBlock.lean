import Levine.SevenProductColumns
import Mathlib.Logic.Equiv.Fin.Basic

/-! Integer arithmetic for a packed matrix. The thirty-two consecutive
lanes of each input word hold its thirty-two joint frequencies. -/
namespace Levine.BookPair.Block
open Levine.SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1600000

abbrev Row := Fin 32

def base := Packed.wordBase

def radix := base^32

def lanes {n : ℕ} (b : ℕ) (f : Fin n → ℕ) := ∑ i,f i*b^i.val

def matrix {n : ℕ} (f : Fin n → Row → ℤ) : ℤ :=
  ∑ i,Packed.vector (f i)*(radix:ℤ)^i.val

def sparse {n : ℕ} (f : Fin n → ℕ) := lanes radix f

theorem split_lanes (b : ℕ) {n : ℕ} (f : Fin (n+1) → ℕ) :
    lanes b f=f 0+b*lanes b (fun i => f i.succ) := by
  unfold lanes
  rw [Fin.sum_univ_succ,Finset.mul_sum]
  simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem vector_polynomial {n : ℕ} (f : Fin n → ℤ) :
    Packed.vector f=∑ i,f i*(base:ℤ)^i.val := by
  induction n with
  | zero => simp [Packed.vector,Packed.packed]
  | succ n ih =>
    rw [Fin.sum_univ_succ]
    unfold Packed.vector
    rw [List.ofFn_succ,Packed.packed]
    rw [←Packed.vector,ih]
    simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ,Finset.mul_sum,base]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    ring

theorem vector_lanes {n : ℕ} (f : Fin n → ℕ) :
    Packed.vector (fun i => (f i:ℤ))=(lanes base f:ℤ) := by
  simp only [vector_polynomial,lanes,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow]

theorem lanes_lt {n : ℕ} (f : Fin n → ℕ) (bounds : ∀ i,f i<base) : lanes base f<base^n := by
  induction n with
  | zero => simp [lanes]
  | succ n ih =>
    rw [split_lanes,pow_succ]
    have t := ih (fun i => f i.succ) (fun i => bounds i.succ)
    have r := bounds 0
    change f 0+4294967296*lanes base (fun i => f i.succ)<base^n*4294967296
    change f 0<4294967296 at r
    omega

theorem digit_lanes {n : ℕ} (f : Fin n → ℕ) (bounds : ∀ i,f i<base) (i : Fin n) :
    Packed.digit (lanes base f) i.val=f i := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    rw [split_lanes]
    refine Fin.cases ?_ (fun i => ?_) i
    · change ((f 0+base*lanes base (fun i => f i.succ))/1)%base=f 0
      rw [Nat.div_one,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (bounds 0)]
    · rw [Fin.val_succ,Packed.digit_succ]
      change Packed.digit ((f 0+base*lanes base (fun j => f j.succ))/base) i.val=f i.succ
      rw [Nat.add_mul_div_left _ _ (by decide : 0<base),Nat.div_eq_of_lt (bounds 0),Nat.zero_add]
      exact ih _ (fun j => bounds j.succ) i

theorem digit_and (x y i : ℕ) : Packed.digit (x &&& y) i=Packed.digit x i &&& Packed.digit y i := by
  have b : Packed.wordBase^i=2^(32*i) := by rw [pow_mul];rfl
  unfold Packed.digit
  rw [b,←Nat.shiftRight_eq_div_pow,←Nat.shiftRight_eq_div_pow,←Nat.shiftRight_eq_div_pow,Nat.shiftRight_and_distrib]
  exact Nat.and_mod_two_pow (n:=32)

theorem flatten {n : ℕ} (f : Fin n → Row → ℤ) :
    Packed.vector (fun i : Fin (n*32) => f i.divNat i.modNat)=matrix f := by
  rw [vector_polynomial,←finProdFinEquiv.sum_comp (fun i : Fin (n*32) => f i.divNat i.modNat*(base:ℤ)^i.val),
    Fintype.sum_prod_type]
  unfold matrix
  apply Finset.sum_congr rfl
  intro w _
  rw [vector_polynomial,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro s _
  have eq := finProdFinEquiv.symm_apply_apply (w,s)
  have l : (finProdFinEquiv (w,s)).divNat=w := congrArg Prod.fst eq
  have r : (finProdFinEquiv (w,s)).modNat=s := congrArg Prod.snd eq
  rw [l,r]
  change f w s*(base:ℤ)^(s.val+32*w.val)=f w s*(base:ℤ)^s.val*(radix:ℤ)^w.val
  rw [pow_add,pow_mul,show (radix:ℤ)=(base:ℤ)^32 by norm_cast]
  ring

theorem sparse_lanes {n : ℕ} (h : Fin n → ℕ) :
    sparse h=lanes base (fun i : Fin (n*32) => if i.modNat=0 then h i.divNat else 0) := by
  unfold sparse lanes
  rw [←finProdFinEquiv.sum_comp (fun i : Fin (n*32) => (if i.modNat=0 then h i.divNat else 0)*base^i.val),
    Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro w _
  have lr (s : Row) : (finProdFinEquiv (w,s)).divNat=w ∧ (finProdFinEquiv (w,s)).modNat=s :=
    ⟨congrArg Prod.fst (finProdFinEquiv.symm_apply_apply (w,s)),congrArg Prod.snd (finProdFinEquiv.symm_apply_apply (w,s))⟩
  simp only [(lr _).1,(lr _).2,ite_mul,zero_mul,Finset.sum_ite_eq',mem_univ,if_true]
  change h w*radix^w.val=h w*base^(0+32*w.val)
  rw [zero_add,pow_mul]
  rfl

theorem broadcast {n : ℕ} (h : Fin n → ℕ) :
    matrix (fun w _ => (h w:ℤ))=(sparse h:ℤ)*(Packed.ones 32:ℤ) := by
  simp only [matrix,Packed.constant,sparse,lanes,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  ring

end Levine.BookPair.Block
