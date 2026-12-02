import Levine.Quotient.CensusPacked
import Levine.Quotient.CensusCosets

/-! Exact membership and admissibility masks for a full row of the census. -/

namespace Levine.SpaceCensus.Packed

open Anchor Quotient SpaceCensus Finset
open scoped BigOperators Classical

private theorem xor_inj (a : Code) : Function.Injective (fun w => wordXor w a) := by
  intro u v h
  simpa [word_assoc] using congrArg (fun x => wordXor x a) h

private theorem xor_summands (a b : Code) : wordXor (wordXor a b) a=b := by
  rw [word_comm a b,word_assoc,word_self,word_zero]

private theorem shifted_mem {a w : Code} {b : Basis} :
    w∈(items b).image (fun t => wordXor t a) ↔ wordXor w a∈items b := by
  constructor
  · rintro hm
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hm
    simpa only [word_assoc,word_self,word_zero] using hu
  · intro h
    exact Finset.mem_image.mpr ⟨wordXor w a,h,by simp [word_assoc]⟩

def members : Basis → ℕ
  | [] => 1
  | x::xs => let b := members xs; b ||| shift x b

theorem members_bit (b : Basis) (w : Code) : (members b).testBit w.val=true ↔ w∈items b := by
  induction b generalizing w with
  | nil =>
    change (1 : ℕ).testBit w.val=true ↔ w∈({0} : Finset Code)
    rw [Nat.testBit_one_eq_true_iff_self_eq_zero,Finset.mem_singleton]
    constructor
    · intro h
      apply Fin.ext
      exact h
    · intro h
      exact congrArg Fin.val h
  | cons a b ih =>
    simp only [members,Nat.testBit_or,Bool.or_eq_true,shift_bit,ih,items,Finset.mem_union,shifted_mem]

private theorem disjoint_rows {a : Code} {b : Basis} (h : a∉items b) :
    Disjoint (items b) ((items b).image (fun w => wordXor w a)) := by
  apply Finset.disjoint_left.mpr
  intro w hw hx
  have hu := (decode_mem b (wordXor w a)).mpr (shifted_mem.mp hx)
  have hv := (decode b).add_mem hu ((decode_mem b w).mpr hw)
  rw [← vector_xor,xor_summands] at hv
  exact h ((decode_mem b a).mp hv)

theorem card_rows (b : Basis) (h : rankCheck b=true) : (items b).card=2^b.length := by
  induction b with
  | nil => simp [items]
  | cons a b ih =>
    obtain ⟨hn,hr⟩ := Bool.and_eq_true_iff.mp h
    rw [items,Finset.card_union_of_disjoint (disjoint_rows (of_decide_eq_true hn)),Finset.card_image_of_injective _ (xor_inj a),ih hr]
    simp [pow_succ,Nat.mul_two]

theorem raw_sum (b : Basis) (w : Code) (hr : rankCheck b=true) :
    rawCost b w=∑ t∈items b, leaderNat (wordXor w t).val := by
  induction b generalizing w with
  | nil => simp [rawCost,items]
  | cons a b ih =>
    obtain ⟨hn,hb⟩ := Bool.and_eq_true_iff.mp hr
    rw [rawCost,items,Finset.sum_union (disjoint_rows (of_decide_eq_true hn)),
      Finset.sum_image (fun _ _ _ _ e => xor_inj a e),ih _ hb,ih _ hb]
    apply congrArg (fun n : ℕ => (∑ z∈items b, leaderNat (wordXor w z).val)+n)
    apply Finset.sum_congr rfl
    intro j _
    rw [word_assoc,word_comm a j]

theorem raw_zero (b : Basis) (hr : rankCheck b=true) : rawCost b 0=cost b := by
  simp only [raw_sum b 0 hr,zero_word,cost]

def freeMask : List Pivot → ℕ
  | [] => fullMask
  | a::p => (fullMask ^^^ highMask a.index.val) &&& freeMask p

theorem free_bit (p : List Pivot) (w : Code) : (freeMask p).testBit w.val=free p w := by
  induction p with
  | nil => simp [free,freeMask,at_fullMask]
  | cons a p ih =>
    simp only [freeMask,Nat.testBit_and,Nat.testBit_xor,at_fullMask,high_bit,ih,free,List.all_cons,Pivot.bit]
    cases w.val.testBit a.index.val <;> rfl

def eligible (p : List Pivot) : ℕ :=
  let b := pivotBasis p
  let costs := costPlanes b
  freeMask p &&& below costs (7*2^b.length-value costs 0)

theorem eligible_bit {p : List Pivot} {w : Code} (hr : rankCheck (pivotBasis p)=true)
    (hn : w∉items (pivotBasis p)) (hw : free p w=true) (hg : good (w::pivotBasis p)=true) :
    (eligible p).testBit w.val=true := by
  let b := pivotBasis p
  have hh : rankCheck (w::b)=true := by simp [rankCheck,hn,hr,b]
  have hc := of_decide_eq_true hg
  change 2*cost (w::b) < 7*(items (w::b)).card at hc
  rw [← raw_zero _ hh,rawCost,zero_word,card_rows _ hh,List.length_cons,pow_succ] at hc
  simp only [eligible,Nat.testBit_and,free_bit,hw,Bool.true_and,below_spec,cost_value]
  change rawCost b w < 7*2^b.length-rawCost b 0
  omega

end Levine.SpaceCensus.Packed
