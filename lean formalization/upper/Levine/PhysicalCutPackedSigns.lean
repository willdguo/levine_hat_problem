import Levine.SevenProductPackedSupport

/-! One guard bit records the sign of each signed 32-bit coefficient.
Adding half the radix to every coefficient puts its sign in the high
bit without borrowing across neighboring coefficients. -/
namespace Levine.PhysicalCutMasks
open SevenProduct

private def naturalVector : {n : ℕ} → (Fin n → ℕ) → ℕ
  | 0, _ => 0
  | n+1, f => 2^32*naturalVector (n:=n) (fun j => f j.succ)+f 0

private theorem natural_cast {n : ℕ} (f : Fin n → ℕ) :
    (naturalVector f:ℤ)=Packed.vector (fun i => (f i:ℤ)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [naturalVector,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
      Packed.vector,List.ofFn_succ,Packed.packed]
    rw [ih]
    change (2:ℤ)^32 * _ + _ = _ + (4294967296:ℤ) * _
    unfold Packed.vector
    ring

private theorem natural_bit {n : ℕ} (f : Fin n → ℕ) (bound : ∀ i,f i<2^32) (i : Fin n) :
    (naturalVector f).testBit (32*i.val+31) = (f i).testBit 31 := by
  induction n with
  | zero => exact i.elim0
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · rw [naturalVector,Nat.testBit_two_pow_mul_add _ (bound 0)]
      rfl
    · change (2^32*naturalVector (fun t => f t.succ)+f 0).testBit (32*(j.val+1)+31)=_
      rw [Nat.testBit_two_pow_mul_add _ (bound 0),if_neg (by omega : ¬32*(j.val+1)+31<32),
        show 32*(j.val+1)+31-32=32*j.val+31 by omega]
      exact ih (fun t => f t.succ) (fun t => bound t.succ) j

/-- A set high bit certifies a nonnegative coefficient. Other
coefficients may have either sign. -/
theorem sign_of_guard {n : ℕ} (f : Fin n → ℤ)
    (bound : ∀ i, -(Packed.marker:ℤ)≤f i ∧ f i<Packed.marker) (j : Fin n)
    (marked : (Packed.vector f + (Packed.marker:ℤ)*Packed.ones n).toNat.testBit (32*j.val+31)=true) : 0≤f j := by
  let g (i : Fin n) := (f i+(Packed.marker:ℤ)).toNat
  have read (i : Fin n) : (g i:ℤ)=f i+(Packed.marker:ℤ) := by
    apply Int.toNat_of_nonneg
    obtain ⟨lo,_⟩ := bound i
    omega
  have small (i : Fin n) : g i < 2^32 := by
    have e := read i
    obtain ⟨_,hi⟩ := bound i
    norm_num [Packed.marker] at e hi ⊢
    omega
  have value : (naturalVector g:ℤ) = Packed.vector f+(Packed.marker:ℤ)*Packed.ones n := by
    rw [natural_cast]
    simp only [read,Packed.vector_add,Packed.constant]
  rw [←value,Int.toNat_natCast,natural_bit g small] at marked
  rw [Nat.testBit_eq_decide_div_mod_eq,decide_eq_true_eq] at marked
  have eq := read j
  have hi := small j
  norm_num [Packed.marker] at marked eq hi
  omega

end Levine.PhysicalCutMasks
