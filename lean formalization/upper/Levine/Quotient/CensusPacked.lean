import Levine.Quotient.CensusPackedBase

/-! Exact parallel arithmetic for all 2,048 quotient words. A natural number
stores one Boolean for each word. Hamming-cost addition and comparison act
on entire bit planes, with their ordinary integer semantics proved below. -/

namespace Levine.SpaceCensus.Packed

open Anchor Quotient SpaceCensus
open scoped BigOperators Classical

theorem high_bit (j : Fin 11) (w : Code) : (highMask j.val).testBit w.val = w.val.testBit j.val :=
  beq_iff_eq.mp (Bool.and_eq_true_iff.mp (address_ok j w)).1

theorem swap_bit (j : Fin 11) (m : ℕ) (w : Code) : (swap j m).testBit w.val = m.testBit (wordXor w (unit j)).val := by
  have ha := (Bool.and_eq_true_iff.mp (address_ok j w)).2
  change (if (highMask j.val).testBit w.val then _ else _) = true at ha
  simp only [swap,Nat.testBit_or,Nat.testBit_and,Nat.testBit_shiftLeft,Nat.testBit_shiftRight,
    Nat.testBit_xor,at_fullMask,wordXor,unit]
  cases h : (highMask j.val).testBit w.val
  · have e : 2^j.val+w.val=w.val ^^^ 2^j.val := of_decide_eq_true (by simpa only [h,Bool.false_eq_true,if_false] using ha)
    simp [e]
  · obtain ⟨le,e⟩ : w.val ≥ 2^j.val ∧ w.val-2^j.val=w.val ^^^ 2^j.val := of_decide_eq_true (by simpa only [h,if_true] using ha)
    simp [le,e]

theorem word_assoc (a b c : Code) : wordXor (wordXor a b) c=wordXor a (wordXor b c) := Fin.ext (Nat.xor_assoc ..)
theorem word_comm (a b : Code) : wordXor a b=wordXor b a := Fin.ext (Nat.xor_comm ..)
@[simp] theorem word_zero (a : Code) : wordXor a 0=a := Fin.ext (Nat.xor_zero _)
@[simp] theorem zero_word (a : Code) : wordXor 0 a=a := Fin.ext (Nat.zero_xor _)
@[simp] theorem word_self (a : Code) : wordXor a a=0 := Fin.ext (Nat.xor_self _)

theorem aux_bit (x : Code) (m : ℕ) (j : ℕ) (w : Code) :
    (shiftAux x m j).testBit w.val = m.testBit (wordXor w (maskAux x j)).val := by
  induction j generalizing w with
  | zero => simp [shiftAux,maskAux]
  | succ j ih =>
    by_cases h : j < 11
    · cases e : x.val.testBit j <;> simp [shiftAux,maskAux,h,e,swap_bit,ih,word_assoc]
    · simp [shiftAux,maskAux,h,ih]

def shift (x : Code) (m : ℕ) := shiftAux x m 11

theorem shift_bit (x : Code) (m : ℕ) (w : Code) : (shift x m).testBit w.val = m.testBit (wordXor w x).val := by
  simp [shift,aux_bit,mask_full]

def addPlanes : List ℕ → List ℕ → ℕ → List ℕ
  | [],[],c => [c]
  | x::xs,y::ys,c => (x ^^^ y ^^^ c) :: addPlanes xs ys ((x &&& y) ||| ((x ^^^ y) &&& c))
  | _,_,_ => []

theorem add_value (a b : List ℕ) (c : ℕ) (w : Code) (hl : a.length=b.length) :
    value (addPlanes a b c) w = value a w + value b w + bitVal (c.testBit w.val) := by
  induction a generalizing b c with
  | nil =>
    cases b <;> simp_all [addPlanes,value]
  | cons a l ih =>
    cases b with
    | nil => simp at hl
    | cons b t =>
      have ht : l.length=t.length := by simpa using hl
      simp only [addPlanes,value,Nat.testBit_xor,Nat.testBit_or,Nat.testBit_and,ih _ _ ht]
      cases a.testBit w.val <;> cases b.testBit w.val <;> cases c.testBit w.val <;> simp [bitVal] <;> omega

theorem value_shift (l : List ℕ) (x w : Code) : value (l.map (shift x)) w = value l (wordXor w x) := by
  induction l with
  | nil => rfl
  | cons m l ih => simp only [List.map_cons,value,shift_bit,ih]

def costPlanes : Basis → List ℕ
  | [] => leaders
  | x::xs => let p := costPlanes xs; addPlanes p (p.map (shift x)) 0

def rawCost : Basis → Code → ℕ
  | [],w => leaderNat w.val
  | a::b,w => rawCost b w + rawCost b (wordXor w a)

theorem cost_value (b : Basis) (w : Code) : value (costPlanes b) w = rawCost b w := by
  induction b generalizing w with
  | nil => exact leaders_spec w
  | cons a b ih =>
    rw [costPlanes,rawCost,add_value _ _ _ _ (List.length_map ..).symm,value_shift,ih,ih]
    simp [bitVal]

/-- Each successive bit has twice the weight of all units at the preceding
position. A tie inherits the comparison accumulated at lower positions. -/
def belowAux : List ℕ → ℕ → ℕ → ℕ
  | [],n,c => if n=0 then c else fullMask
  | x::xs,n,c => let nx := fullMask ^^^ x
    belowAux xs (n/2) (if n%2=1 then nx ||| c else nx &&& c)

theorem below_bit (xs : List ℕ) (n c : ℕ) (w : Code) :
    (belowAux xs n c).testBit w.val = true ↔ value xs w < n ∨ value xs w=n ∧ c.testBit w.val=true := by
  induction xs generalizing n c with
  | nil =>
    by_cases hn : n=0 <;> simp [belowAux,value,hn,at_fullMask]
    omega
  | cons a xs ih =>
    rw [belowAux,ih]
    cases ha : a.testBit w.val <;> cases hc : c.testBit w.val <;> by_cases hn : n%2=1 <;>
      simp [value,ha,hc,hn,Nat.testBit_xor,at_fullMask,bitVal] <;> omega

def below (xs : List ℕ) (n : ℕ) := belowAux xs n 0

theorem below_spec (xs : List ℕ) (n : ℕ) (w : Code) : (below xs n).testBit w.val=true ↔ value xs w < n := by
  simp [below,below_bit]

end Levine.SpaceCensus.Packed
