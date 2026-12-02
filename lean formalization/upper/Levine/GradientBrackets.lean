import Levine.GradientPackedTable
import Levine.GraphRankOnePlanes

/-! The 16 character choices and 1,024 orientations occupy adjoining
blocks of one binary truth table. A proposed lower and upper value at
each orientation can consequently be tested for all 16 characters by
two integer comparisons on bit planes. -/

namespace Levine.GradientBrackets

open GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed GradientMask Finset
open private contribution_read from Levine.GradientPackedTable
open private pop_eq_sum from Levine.QuotientCoding
open scoped BigOperators

set_option exponentiation.threshold 32768

def blocks (a : List ℕ) := a.foldr (fun x y=>2^1024*y+x%2^1024) 0

theorem block_read {d : ℕ} (f : Fin d→ℕ) (r : Fin d) (z : Fin 1024) :
    (blocks (List.ofFn f)).testBit (1024*r.val+z.val)=(f r).testBit z.val := by
  induction d with
  | zero => exact Fin.elim0 r
  | succ d ih =>
    refine Fin.cases ?_ (fun t=>?_) r
    · rw [List.ofFn_succ]
      simp only [Fin.val_zero,Nat.mul_zero,Nat.zero_add]
      change (2^1024*blocks _+f 0%2^1024).testBit z.val=_
      rw [Nat.testBit_two_pow_mul_add _ (Nat.mod_lt _ (Nat.two_pow_pos _)),if_pos z.isLt,
        Nat.testBit_mod_two_pow,decide_eq_true z.isLt,Bool.true_and]
    · rw [List.ofFn_succ]
      change (2^1024*blocks _+f 0%2^1024).testBit (1024*(t.val+1)+z.val)=_
      rw [Nat.testBit_two_pow_mul_add _ (Nat.mod_lt _ (Nat.two_pow_pos _)),if_neg (by omega),
        show 1024*(t.val+1)+z.val-1024=1024*t.val+z.val by omega,ih]

def col (j : Fin 15) : ℕ := blocks (List.ofFn (fun r : Fin 16=>
  contribution 32767 (Quotient.simplexMask r.val) j))

def piece (cols : Fin 15→ℕ) (c : ℕ) (j : Fin 15) : List ℕ :=
  if c.testBit j.val then [cols j] else []

def countWith (cols : Fin 15→ℕ) (c : ℕ) := (List.ofFn (piece cols c)).foldr GraphPlanes.plus []

theorem count_read (c : ℕ) (r : Fin 16) (z : Fin 1024) :
    (GraphPlanes.read (1024*r.val+z.val) (countWith col c) : ℤ)=
      entry c (pack (CensusOrientation.bitRepresentative z)) r := by
  let atRead := GraphPlanes.read (1024*r.val+z.val)
  have folded (t : List (List ℕ)) : atRead (t.foldr GraphPlanes.plus [])=(t.map atRead).sum := by
    induction t with
    | nil => rfl
    | cons a l ih =>
      change GraphPlanes.read _ (GraphPlanes.plus a _)=atRead a+(l.map atRead).sum
      rw [GraphPlanes.read_plus,←ih]
  rw [countWith,show GraphPlanes.read (1024*r.val+z.val)=atRead from rfl,folded,List.map_ofFn,List.sum_ofFn]
  unfold entry Quotient.pop15
  rw [pop_eq_sum,Nat.cast_sum]
  apply sum_congr rfl
  intro j _
  have full : (32767:ℕ).testBit j.val=true :=
    (Nat.testBit_two_pow_sub_one 15 j.val).trans (decide_eq_true j.isLt)
  have al := contribution_read 32767 (Quotient.simplexMask r.val) j z
  simp only [Nat.testBit_and,full,Bool.true_and] at al
  by_cases hc:c.testBit j.val=true
  · simp only [Function.comp_apply,piece,hc,if_true,atRead,GraphPlanes.read,col,block_read,al,
      Nat.testBit_and,Bool.true_and,mul_zero,add_zero]
    cases (pack (CensusOrientation.bitRepresentative z) ^^^ Quotient.simplexMask r.val).testBit j.val <;> rfl
  · have hf : c.testBit j.val=false := Bool.eq_false_iff.mpr hc
    simp [Function.comp_apply,piece,hf,atRead,GraphPlanes.read,Nat.testBit_and,CutSpace.indicator]

def repeated (p : List ℕ) := p.map (fun m=>blocks (List.ofFn fun _ : Fin 16=>m))

theorem repeat_read (p : List ℕ) (r : Fin 16) (z : Fin 1024) :
    GraphPlanes.read (1024*r.val+z.val) (repeated p)=value p (code z) := by
  induction p with
  | nil => rfl
  | cons m t ih =>
    change ((blocks (List.ofFn fun _ : Fin 16=>m)).testBit (1024*r.val+z.val)).toNat+
      2*GraphPlanes.read (1024*r.val+z.val) (repeated t)=bitVal (m.testBit z.val)+2*value t (code z)
    rw [block_read,ih]
    cases m.testBit z.val <;> rfl

def ones : ℕ := 2^16384-1

theorem comparison {a b : List ℕ} (eq : GraphPlanes.leMask ones a b=ones) (r : Fin 16) (z : Fin 1024) :
    GraphPlanes.read (1024*r.val+z.val) a≤GraphPlanes.read (1024*r.val+z.val) b := by
  have h : ones.testBit (1024*r.val+z.val)=true :=
    (Nat.testBit_two_pow_sub_one 16384 _).trans (decide_eq_true (by omega))
  apply (GraphPlanes.leMask_bit _ _ h _ _).mp
  rw [eq,h]

def Upper (c : ℕ) (p : List ℕ) := ∀ z : Fin 1024,
  distanceRange c (pack (CensusOrientation.bitRepresentative z))≤(value p (code z):ℤ)

theorem correct {c : ℕ} {p lo hi scores : List ℕ} (eq : countWith col c=scores)
    (lower : GraphPlanes.leMask ones (repeated lo) scores=ones)
    (upper : GraphPlanes.leMask ones scores (repeated hi)=ones)
    (gap : leTables hi (GradientPacked.plus lo p)=true) : Upper c p := by
  intro z
  let e := entry c (pack (CensusOrientation.bitRepresentative z))
  obtain ⟨a,_,ha⟩ := exists_mem_eq_sup' univ_nonempty e
  obtain ⟨b,_,hb⟩ := exists_mem_eq_inf' univ_nonempty e
  change univ.sup' univ_nonempty e - univ.inf' univ_nonempty e ≤ _
  rw [ha,hb]
  change entry c _ a-entry c _ b≤_
  have top := comparison upper a z
  have bot := comparison lower b z
  rw [←eq,repeat_read] at top bot
  have top' := count_read c a z
  have bot' := count_read c b z
  have width := le_at _ _ gap z
  rw [plus_value] at width
  omega

end Levine.GradientBrackets
