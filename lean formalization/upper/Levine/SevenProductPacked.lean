import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.List.OfFn
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Checking pointwise domination of integer scores in parallel. Each field
has 32 bits. A zero in the high bit of every difference detects the absence
of a negative coefficient. All arithmetic is evaluated by Lean's kernel. -/

namespace Levine.SevenProduct.Packed

open scoped BigOperators

def wordBase : ℕ := 4294967296
def marker : ℕ := 2147483648

def packed : List ℤ → ℤ
  | [] => 0
  | z::zs => z+(wordBase:ℤ)*packed zs

def guard : ℕ → ℕ
  | 0 => 0
  | n+1 => 2^32*guard n+2^31

private theorem marked (n j : ℕ) (hj : j<n) : (guard n).testBit (32*j+31)=true := by
  induction n generalizing j with
  | zero => omega
  | succ n ih =>
    rw [guard,Nat.testBit_two_pow_mul_add _ (by decide : 2^31<2^32)]
    cases j with
    | zero =>
      simp only [Nat.mul_zero,Nat.zero_add,show 31<32 by decide,if_true]
      decide
    | succ j =>
      rw [if_neg (by omega),show 32*(j+1)+31-32=32*j+31 by omega]
      exact ih j (by omega)

private theorem bits_false {z n : ℕ} (h : (z &&& guard n)=0) (j : ℕ) (h' : j<n) :
    z.testBit (32*j+31)=false := by
  have t := congrArg (fun k : ℕ => k.testBit (32*j+31)) h
  simpa [Nat.testBit_and,marked n j h'] using t

private theorem small_rem (z : ℕ) (h : z.testBit 31=false) : z%4294967296<2147483648 := by
  rw [Nat.testBit_eq_decide_div_mod_eq] at h
  norm_num at h
  have m := Nat.mod_lt (z/2147483648) (by decide : 0<2)
  have a := Nat.div_add_mod z 2147483648
  have b := Nat.div_add_mod (z/2147483648) 2
  omega

private theorem soundBits (v : List ℤ) (z : ℕ) (code : (z:ℤ)=packed v)
    (small : ∀ x ∈ v, -(marker:ℤ)<x ∧ x<marker)
    (zeroBits : ∀ j<v.length,z.testBit (32*j+31)=false) : ∀ x∈v,0≤x := by
  induction v generalizing z with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨xmin,xmax⟩ := small x (by simp)
    have bit0 := zeroBits 0 (by simp)
    simp only [Nat.mul_zero,Nat.zero_add] at bit0
    have rem := small_rem z bit0
    dsimp only [packed,wordBase] at code
    norm_num [marker] at xmin xmax
    have remZ : (z:ℤ)%4294967296<2147483648 := by exact_mod_cast rem
    have xpos : 0≤x := by omega
    have rest : ((z/4294967296:ℕ):ℤ)=packed xs := by omega
    have tail (j : ℕ) (hj : j<xs.length) : (z/4294967296).testBit (32*j+31)=false := by
      change (z/2^32).testBit (32*j+31)=false
      rw [Nat.testBit_div_two_pow,show 32*j+31+32=32*(j+1)+31 by omega]
      exact zeroBits (j+1) (by simp;omega)
    intro w hw
    rcases List.mem_cons.mp hw with rfl|wmem
    · exact xpos
    · exact ih _ rest (fun y hy => small _ (List.mem_cons_of_mem _ hy)) tail _ wmem

theorem dominates (v : List ℤ) (small : ∀ x∈v,-(marker:ℤ)<x ∧ x<marker)
    (pos : 0≤packed v) (test : (packed v).toNat &&& guard v.length=0) : ∀ z∈v,0≤z :=
  soundBits v _ (Int.toNat_of_nonneg pos) small (bits_false test)

def vector {n : ℕ} (f : Fin n → ℤ) := packed (List.ofFn f)

theorem vector_zero (n : ℕ) : vector (fun _ : Fin n => (0:ℤ))=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [vector,List.ofFn_succ,packed,zero_add]
    rw [← vector,ih,mul_zero]

theorem vector_add {n : ℕ} (f g : Fin n → ℤ) :
    vector (fun i => f i+g i)=vector f+vector g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [vector,List.ofFn_succ,packed]
    rw [← vector,ih]
    unfold vector
    ring

theorem vector_mul {n : ℕ} (k : ℤ) (f : Fin n → ℤ) :
    vector (fun i => k*f i)=k*vector f := by
  induction n with
  | zero => simp [vector,packed]
  | succ n ih =>
    simp only [vector,List.ofFn_succ,packed]
    rw [← vector,ih]
    unfold vector
    ring

theorem vector_sub {n : ℕ} (f g : Fin n → ℤ) :
    vector (fun i => f i-g i)=vector f-vector g := by
  have conv := vector_add f (fun i => (-1:ℤ)*g i)
  rw [vector_mul] at conv
  simpa [sub_eq_add_neg] using conv

def accepted (z : ℤ) (n : ℕ) : Bool := decide (0≤z) && ((z.toNat &&& guard n)==0)

theorem vector_dominates {n : ℕ} (f g : Fin n → ℤ)
    (small : ∀ i,-(marker:ℤ)<f i-g i ∧ f i-g i<marker)
    (check : accepted (vector f-vector g) n=true) : ∀ i,g i≤f i := by
  rw [← vector_sub] at check
  simp only [accepted,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at check
  have s : ∀ x∈List.ofFn (fun i => f i-g i),-(marker:ℤ)<x ∧ x<marker := by
    intro x hx
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp hx
    exact small i
  intro i
  apply sub_nonneg.mp
  apply dominates _ s check.1 (by simpa using check.2)
  exact List.mem_ofFn.mpr ⟨i,rfl⟩

def digit (z i : ℕ) := (z / wordBase^i)%wordBase

theorem digit_succ (z i : ℕ) : digit z (i+1)=digit (z/wordBase) i := by
  simp [digit,pow_succ',Nat.div_div_eq_div_mul]

theorem decode_vector (n z : ℕ) (hz : z<wordBase^n) :
    vector (fun i : Fin n => (digit z i.val:ℤ))=(z:ℤ) := by
  induction n generalizing z with
  | zero =>
    simp only [pow_zero] at hz
    have h : z=0 := by omega
    subst z
    rfl
  | succ n ih =>
    have htail : z/wordBase < wordBase^n := (Nat.div_lt_iff_lt_mul (by decide)).mpr (by simpa [pow_succ] using hz)
    simp only [vector,List.ofFn_succ,packed,Fin.val_zero,Fin.val_succ,digit_succ]
    rw [← vector,ih _ htail]
    have Z : ((z%wordBase:ℕ):ℤ)+(wordBase:ℤ)*((z/wordBase:ℕ):ℤ)=(z:ℤ) := by
      exact_mod_cast Nat.mod_add_div z wordBase
    simpa [digit] using Z

theorem digit_small (n z : ℕ) (guarded : (z &&& guard n)=0) (i : Fin n) : digit z i.val < marker := by
  have h := bits_false guarded i.val i.isLt
  have powers : wordBase^i.val=2^(32*i.val) := by
    change ((2:ℕ)^32)^i.val=2^(32*i.val)
    exact (pow_mul _ _ _).symm
  rw [show 32*i.val+31=31+32*i.val by omega,← Nat.testBit_div_two_pow] at h
  change z/wordBase^i.val%wordBase<marker
  rw [powers]
  exact small_rem _ h

private theorem mod_total (v : List ℤ) : packed v % 4294967295 = v.sum % 4294967295 := by
  induction v with
  | nil => rfl
  | cons a l ih =>
    have b : (wordBase:ℤ)%4294967295=1 := by decide
    simp only [packed,List.sum_cons]
    rw [Int.add_emod,Int.mul_emod,b,one_mul,Int.emod_emod,ih,← Int.add_emod]

theorem sum_digits {n z k : ℕ} (hz : z<wordBase^n) (small : ∀ i : Fin n,digit z i.val≤k)
    (bound : n*k<4294967295) : (∑ i : Fin n, (digit z i.val:ℤ))=z%4294967295 := by
  have nonneg : 0≤∑ i : Fin n, (digit z i.val:ℤ) := Finset.sum_nonneg (fun _ _ => Int.natCast_nonneg _)
  have upper : (∑ i : Fin n, (digit z i.val:ℤ)) ≤ n*k := by
    simpa using Finset.sum_le_sum (s:=(Finset.univ : Finset (Fin n))) (fun i _ =>
      (show (digit z i.val:ℤ)≤k by exact_mod_cast small i))
  have strict : (∑ i : Fin n, (digit z i.val:ℤ)) < 4294967295 := by
    exact upper.trans_lt (by exact_mod_cast bound)
  have h := mod_total (List.ofFn (fun i : Fin n => (digit z i.val:ℤ)))
  rw [← vector,decode_vector _ _ hz,List.sum_ofFn,Int.emod_eq_of_lt nonneg strict] at h
  exact h.symm

end Levine.SevenProduct.Packed
