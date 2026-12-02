import Levine.FourSeedMachine
import Levine.GraphRankOneUnsigned

namespace Levine.FourSeed
open Anchor CutSpace QuotientBridge Finset
open scoped BigOperators

/-- The same four coefficients are used for edge-incidence vectors and for binary cut values. -/
def mixBit (h : ℕ) (f : Seed → Bit) : Bit :=
  (if h.testBit 0 then f 0 else 0)+(if h.testBit 1 then f 1 else 0)+
  (if h.testBit 2 then f 2 else 0)+(if h.testBit 3 then f 3 else 0)

def value (m : ℕ) (z : Name → Bit) : Bit := ∑ a,if m.testBit a.val then z a else 0

@[simp] theorem value_zero (z : Name → Bit) : value 0 z=0 := by simp [value]

private theorem xor_scalar : ∀ (a b : Bool) (x : Bit),
    (if a ^^ b then x else 0)=(if a then x else 0)+(if b then x else 0) := by decide

@[simp] theorem value_xor (a b : ℕ) (z : Name → Bit) : value (a ^^^ b) z=value a z+value b z := by
  simp only [value,Nat.testBit_xor,xor_scalar,Finset.sum_add_distrib]

@[simp] theorem value_unit (d : Name) (z : Name → Bit) : value (2^d.val) z=z d := by
  unfold value
  rw [Finset.sum_eq_single d]
  · simp
  · intro b _ ne
    simp [show d.val≠b.val from fun h => ne (Fin.ext h.symm)]
  · simp

@[simp] theorem value_pair (a b : Name) (z : Name → Bit) : value (pair a b) z=z a+z b := by
  simp [pair]

private theorem value_if (b : Bool) (a : ℕ) (z : Name → Bit) :
    value (if b then a else 0) z=(if b then value a z else 0) := by cases b <;> simp

theorem value_word (code h : ℕ) (z : Name → Bit) : value (word code h) z=
    mixBit h (fun a => z (nameAt code (left a))+z (nameAt code (right a))) := by
  simp only [word,combine,value_xor,value_if,value_pair,mixBit]

@[simp] theorem mixBit_zero (h : ℕ) : mixBit h (fun _ => 0)=0 := by simp [mixBit]

private theorem value_probe (m : ℕ) (d : Name) :
    value m (fun a => if a=d then 1 else 0)=(if m.testBit d.val then 1 else 0) := by
  unfold value
  rw [Finset.sum_eq_single d]
  · simp
  · intro b _ ne
    simp [ne]
  · simp

private theorem flag_injective : ∀ b c : Bool,
    (if b then (1:Bit) else 0)=(if c then 1 else 0) → b=c := by decide

theorem value_ext {a b : ℕ} (ha : a<256) (hb : b<256)
    (all : ∀ z,value a z=value b z) : a=b := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<8
  · let d : Name := ⟨i,hi⟩
    have e := all (fun j => if j=d then 1 else 0)
    rw [value_probe,value_probe] at e
    exact flag_injective _ _ e
  · have hp : 2^8≤2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (ha.trans_le hp),Nat.testBit_lt_two_pow (hb.trans_le hp)]

theorem pair_bound (a b : Name) : pair a b<256 := by
  apply Nat.xor_lt_two_pow (n:=8)
  · exact Nat.pow_lt_pow_right (by decide) a.isLt
  · exact Nat.pow_lt_pow_right (by decide) b.isLt

theorem word_bound (code h : ℕ) : word code h<256 := by
  have part (a : Seed) (b : Bool) : (if b then pair (nameAt code (left a))
      (nameAt code (right a)) else 0)<2^8 := by cases b <;> simp only [Bool.false_eq_true,if_false,if_true] <;> first | exact pair_bound _ _ | decide
  exact Nat.xor_lt_two_pow (Nat.xor_lt_two_pow (Nat.xor_lt_two_pow (part 0 _) (part 1 _)) (part 2 _)) (part 3 _)

theorem two_pair : ∀ a b : Name,a≠b → two (pair a b)=true := by decide +kernel

private theorem mask_eq {k : ℕ} (f : Fin k → Bool) : mask f=GraphPrice.binary f := by
  simp only [mask,GraphPrice.binary,Quotient.encode,List.sum_ofFn]
  apply Finset.sum_congr rfl
  intro t _
  by_cases h : f t=true <;> simp [h]

theorem mask_read {k : ℕ} (f : Fin k → Bool) (t : Fin k) : (mask f).testBit t.val=f t := by
  rw [mask_eq,GraphPrice.binary_bit]

theorem mask_bound {k : ℕ} (f : Fin k → Bool) : mask f<2^k := by
  rw [mask_eq]
  exact (GraphPrice.visible k f).isLt

theorem available_read (k : ℕ) (u : Nonzero) : (available k).testBit u.val=two (word k (u.val+1)) :=
  mask_read _ _

theorem kernel_read (k : ℕ) (h : Fin 16) : (kernel k).testBit h.val=(word k h.val==0) := mask_read _ _

@[simp] theorem incidence_summary (k : ℕ) : incidence (summary k)=available k := by
  have hb : available k<32768 := mask_bound _
  unfold incidence summary
  omega

@[simp] theorem cycles_summary (k : ℕ) : cycles (summary k)=kernel k := by
  have hb : available k<32768 := mask_bound _
  unfold cycles summary
  omega

theorem compatible_of_words {J k : ℕ}
    (all : ∀ u : Nonzero,J.testBit u.val=true → two (word k (u.val+1))=true) :
    compatible J (summary k)=true := by
  unfold compatible
  apply beq_iff_eq.mpr
  rw [incidence_summary]
  apply Nat.eq_of_testBit_eq
  intro i
  change ((J%2^15) &&& available k).testBit i=(J%2^15).testBit i
  simp only [Nat.testBit_and,Nat.testBit_mod_two_pow]
  by_cases hi : i<15
  · let u : Nonzero := ⟨i,hi⟩
    cases hj : J.testBit i with
    | false => simp
    | true =>
      have ha := (available_read k u).trans (all u hj)
      change (available k).testBit i=true at ha
      simp [hi,ha]
  · simp [hi]

end Levine.FourSeed
