import Levine.BookPairBlock

/-! A word can have any positive number of frequency classes. Its
frequency coefficients occupy consecutive 32-bit fields. -/
namespace Levine.BookPair.Rectangular
open Levine.SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 1600000

def radix (k : ℕ) := Block.base^k

def matrix {n k : ℕ} (f : Fin n → Fin k → ℤ) : ℤ :=
  ∑ w,Packed.vector (f w)*(radix k:ℤ)^w.val

def sparse (k : ℕ) {n : ℕ} (f : Fin n → ℕ) := Block.lanes (radix k) f

def units (k n : ℕ) := sparse k (fun _ : Fin n => 1)

theorem flat {n k : ℕ} (f : Fin n → Fin k → ℤ) :
    Packed.vector (fun i : Fin (n*k) => f i.divNat i.modNat)=matrix f := by
  rw [Block.vector_polynomial,←finProdFinEquiv.sum_comp (fun i : Fin (n*k) =>
    f i.divNat i.modNat*(Block.base:ℤ)^i.val),Fintype.sum_prod_type]
  unfold matrix
  apply Finset.sum_congr rfl
  intro w _
  rw [Block.vector_polynomial,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro s _
  have eq := finProdFinEquiv.symm_apply_apply (w,s)
  rw [show (finProdFinEquiv (w,s)).divNat=w from congrArg Prod.fst eq,
    show (finProdFinEquiv (w,s)).modNat=s from congrArg Prod.snd eq]
  change f w s*(Block.base:ℤ)^(s.val+k*w.val)=f w s*(Block.base:ℤ)^s.val*(radix k:ℤ)^w.val
  rw [pow_add,pow_mul,show (radix k:ℤ)=(Block.base:ℤ)^k by norm_cast]
  ring

theorem sparse_flat {n k : ℕ} [NeZero k] (h : Fin n → ℕ) :
    sparse k h=Block.lanes Block.base (fun i : Fin (n*k) => if i.modNat=0 then h i.divNat else 0) := by
  unfold sparse Block.lanes
  rw [←finProdFinEquiv.sum_comp (fun i : Fin (n*k) =>
    (if i.modNat=0 then h i.divNat else 0)*Block.base^i.val),Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro w _
  have lr (s : Fin k) : (finProdFinEquiv (w,s)).divNat=w ∧ (finProdFinEquiv (w,s)).modNat=s :=
    ⟨congrArg Prod.fst (finProdFinEquiv.symm_apply_apply (w,s)),
      congrArg Prod.snd (finProdFinEquiv.symm_apply_apply (w,s))⟩
  simp only [(lr _).1,(lr _).2,ite_mul,zero_mul,Finset.sum_ite_eq',mem_univ,if_true]
  change h w*(radix k)^w.val=h w*Block.base^((0 : Fin k).val+k*w.val)
  rw [Fin.val_zero,zero_add,pow_mul]
  rfl

theorem broadcast {n k : ℕ} (h : Fin n → ℕ) :
    matrix (fun w (_ : Fin k) => (h w:ℤ))=(sparse k h:ℤ)*(Packed.ones k:ℤ) := by
  simp only [matrix,Packed.constant,sparse,Block.lanes,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro w _
  ring

theorem add {n k : ℕ} (f g : Fin n → Fin k → ℤ) :
    matrix (fun w i => f w i+g w i)=matrix f+matrix g := by
  simp only [matrix,Packed.vector_add,add_mul,Finset.sum_add_distrib]

theorem mul {n k : ℕ} (p : ℤ) (f : Fin n → Fin k → ℤ) :
    matrix (fun w i => p*f w i)=p*matrix f := by
  simp only [matrix,Packed.vector_mul,mul_assoc,Finset.mul_sum]

theorem intSum {n k : ℕ} {I : Type*} [Fintype I] (f : I → Fin n → Fin k → ℤ) :
    matrix (fun w i => ∑ t,f t w i)=∑ t,matrix (f t) := by
  simp only [matrix,Packed.vector_sum,Finset.sum_mul]
  exact Finset.sum_comm

theorem mapped {n k : ℕ} {I : Type*} (ts : List I) (f : I → Fin n → Fin k → ℤ) :
    matrix (fun w i => (ts.map (fun t => f t w i)).sum)=(ts.map (fun t => matrix (f t))).sum := by
  induction ts with
  | nil => simp [matrix,Packed.vector_zero]
  | cons t ts ih => simp only [List.map_cons,List.sum_cons,add,ih]

theorem guard_eq (t : ℕ) : Packed.guard t=Packed.marker*Packed.ones t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    simp only [Packed.guard,Packed.ones,ih]
    change 4294967296*(2147483648*Packed.ones t)+2147483648=2147483648*(1+4294967296*Packed.ones t)
    ring

theorem ones_eq (k n : ℕ) : Packed.ones (n*k)=units k n*Packed.ones k := by
  have eq := flat (n:=n) (k:=k) (fun _ _ => (1:ℤ))
  rw [Packed.constant,one_mul] at eq
  have b := broadcast (k:=k) (fun _ : Fin n => 1)
  change matrix (fun (_ : Fin n) (_ : Fin k) => (1:ℤ))=(units k n:ℤ)*(Packed.ones k:ℤ) at b
  exact_mod_cast eq.trans b

/-- One bitwise comparison verifies both variable matrices entry by entry. -/
theorem dominates {n k : ℕ} (f g : Fin n → Fin k → ℤ)
    (small : ∀ w i,-(Packed.marker:ℤ)<f w i-g w i ∧ f w i-g w i<Packed.marker)
    (yes : Packed.accepted (matrix f-matrix g) (n*k)=true) (w : Fin n) (i : Fin k) : g w i≤f w i := by
  rw [←flat,←flat] at yes
  have t := Packed.vector_dominates _ _ (fun j : Fin (n*k) => small j.divNat j.modNat) yes (finProdFinEquiv (w,i))
  have eq := finProdFinEquiv.symm_apply_apply (w,i)
  simpa only [show (finProdFinEquiv (w,i)).divNat=w from congrArg Prod.fst eq,
    show (finProdFinEquiv (w,i)).modNat=i from congrArg Prod.snd eq] using t

end Levine.BookPair.Rectangular
