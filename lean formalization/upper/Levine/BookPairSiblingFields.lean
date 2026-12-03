import Levine.BookPairSiblingMachine
import Levine.BookPairProjectedBudget

/-! A pair of 32-bit entries per word can be broadcast to its sixteen
Walsh classes. The guarded subtraction in the larger array then
verifies both of the bounds in the shorter array. -/
namespace Levine.BookPair.Sibling
open SevenProduct Finset
open scoped BigOperators
open private split_series from Levine.BookPairRectCube
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

private theorem lower_digit (v n i : ℕ) (h : i<n) :
    Packed.digit (v%Packed.wordBase^n) i=Packed.digit v i := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt h)
  have size : n=i+(k+1) := by omega
  unfold Packed.digit
  rw [size,pow_add,Nat.mod_mul_right_div_self,Nat.mod_mod_of_dvd]
  exact dvd_pow_self _ (Nat.succ_ne_zero k)

private theorem upper_digit (v n i : ℕ) :
    Packed.digit (v/Packed.wordBase^n) i=Packed.digit v (n+i) := by
  simp only [Packed.digit,pow_add,Nat.div_div_eq_div_mul]

private theorem base_pow (k : ℕ) : Packed.wordBase^k=2^(32*k) := by
  rw [pow_mul]
  rfl

def pairValue (yes no v i : ℕ) : ℕ :=
  Packed.digit v (2*i)*yes+Packed.digit v (2*i+1)*no

theorem expanded (yes no m v : ℕ) :
    (expand yes no m v:ℤ)=Rectangular.series 16 m (fun i => (pairValue yes no v i:ℤ)) := by
  induction m generalizing v with
  | zero =>
    simp [expand,pairValue,Rectangular.series,Packed.digit,Packed.wordBase,Nat.shiftRight_eq_div_pow]
  | succ m ih =>
    let n := 2^m
    have bits : 2^(64*2^m)=Packed.wordBase^(2*n) := by rw [base_pow];congr 1;dsimp [n];omega
    have upper (i : ℕ) : pairValue yes no (v/Packed.wordBase^(2*n)) i=pairValue yes no v (n+i) := by
      simp only [pairValue,upper_digit,Nat.mul_add,Nat.add_assoc]
    have lower (i : Fin (2^m)) : pairValue yes no (v%Packed.wordBase^(2*n)) i.val=pairValue yes no v i.val := by
      have less : i.val<n := i.isLt
      rw [pairValue,pairValue,lower_digit _ _ _ (by omega),lower_digit _ _ _ (by omega)]
    rw [expand,Nat.shiftLeft_eq,one_mul,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow,bits,
      Nat.cast_add,Nat.shiftLeft_eq,Nat.cast_mul,ih,ih,split_series]
    have high (s : ℕ) : (2:ℤ)^(512*2^s)=(Rectangular.radix 16:ℤ)^(2^s) := by
      rw [show (Rectangular.radix 16:ℤ)=2^512 by decide,pow_mul]
    push_cast
    rw [high]
    have lo :
        Rectangular.series 16 m (fun w => (pairValue yes no (v%Packed.wordBase^(2*n)) w:ℤ)) =
        Rectangular.series 16 m (fun i => (pairValue yes no v i:ℤ)) :=
      Finset.sum_congr rfl fun i _ => by dsimp;rw [lower]
    have hi :
        Rectangular.series 16 m (fun w => (pairValue yes no (v/Packed.wordBase^(2*n)) w:ℤ)) =
        Rectangular.series 16 m (fun w => (pairValue yes no v (2^m+w):ℤ)) :=
      Finset.sum_congr rfl fun i _ => by dsimp;rw [upper]
    rw [lo,hi,mul_comm]

def signClass (a : Fin 3) (u : Fin 8) (c : Fin 16) : Fin 2 :=
  if Projected.phase a u c=1 then 0 else 1

private theorem mask_formula (a : Fin 3) (u : Fin 8) (positive : Bool) :
    Packed.vector (fun c : Fin 16 =>
      if (signClass a u c=0) = (positive=true) then (1:ℤ) else 0)=(mask a u positive:ℤ) :=
  (by decide +kernel : ∀ (a : Fin 3) (u : Fin 8) (b : Bool),
    Packed.vector (fun c : Fin 16 =>
      if (signClass a u c=0) = (b=true) then (1:ℤ) else 0)=(mask a u b:ℤ)) a u positive

theorem signClass_value : ∀ (a : Fin 3) (u : Fin 8) (c : Fin 16),
    (if signClass a u c=0 then (1:ℤ) else -1)=Projected.phase a u c := by decide +kernel

def cap (v w : ℕ) (s : Fin 2) : ℤ := Packed.digit v (2*w+s.val)

theorem expanded_matrix (a : Fin 3) (u : Fin 8) (m v : ℕ) :
    Rectangular.matrix (fun (w : Fin (2^m)) c => cap v w.val (signClass a u c))=
      (expand (mask a u true) (mask a u false) m v:ℤ) := by
  rw [expanded]
  apply Finset.sum_congr rfl
  intro w _
  apply congrArg (·*(Rectangular.radix 16:ℤ)^w.val)
  let p : ℤ := Packed.digit v (2*w.val)
  let q : ℤ := Packed.digit v (2*w.val+1)
  let mark (b : Bool) (c : Fin 16) : ℤ :=
    if (signClass a u c=0) = (b=true) then 1 else 0
  have e : (fun c => cap v w.val (signClass a u c))=
      (fun c => p*mark true c+q*mark false c) := by
    funext c
    generalize hs : signClass a u c=s
    fin_cases s <;> simp [cap,p,q,mark,hs]
  change Packed.vector (fun c => cap v w.val (signClass a u c))=(pairValue _ _ v w.val:ℤ)
  rw [e,Packed.vector_add,Packed.vector_mul,Packed.vector_mul]
  rw [mask_formula a u true,mask_formula a u false]
  simp [pairValue,p,q]

theorem two_ones (v : ℕ) : Projected.fill 1 v=v*Packed.ones 2 := by
  simp [Projected.fill,Nat.shiftLeft_eq,Packed.ones,Packed.wordBase]
  omega

theorem two_flat (m : ℕ) :
    Projected.fill 1 (Projected.sparseUnit 2 m)=Packed.ones ((2^m)*2) := by
  rw [two_ones,Rectangular.sparseUnit_eq,Rectangular.ones_eq]

def Small (v m : ℕ) : Prop := Rectangular.trunc ((2^m)*2) 1048575 v=v

theorem small_cap {v m : ℕ} (small : Small v m) (w : Fin (2^m)) (s : Fin 2) :
    0≤cap v w.val s ∧ cap v w.val s≤1048575 := by
  have x := Rectangular.trunc_digit (n:=(2^m)*2) (l:=1048575) (by decide) v (finProdFinEquiv (w,s))
  rw [show Rectangular.trunc ((2^m)*2) 1048575 v=v from small] at x
  change Packed.digit v (s.val+2*w.val)≤1048575 at x
  rw [Nat.add_comm] at x
  exact ⟨Int.natCast_nonneg _,by unfold cap;exact_mod_cast x⟩

theorem cap_matrix {v m : ℕ} (small : Small v m) :
    Rectangular.matrix (fun (w : Fin (2^m)) s => cap v w.val s)=(v:ℤ) := by
  have size := Rectangular.trunc_lt ((2^m)*2) 1048575 v (by decide)
  rw [show Rectangular.trunc ((2^m)*2) 1048575 v=v from small] at size
  have eq := Rectangular.recover (n:=2^m) (k:=2) v size
  simpa only [Rectangular.entry,cap,Nat.add_comm] using eq

end Levine.BookPair.Sibling
