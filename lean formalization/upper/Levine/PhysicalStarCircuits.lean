import Levine.PhysicalCutMaskPrice
import Levine.PhysicalStarSections
import Levine.LowStarChart

/-! A physical vertex star cannot contain a dependence among distinct
incident edge classes. Every cut has even parity on a dependence, but
the neighboring vertex singles out the class of the chosen edge. -/
namespace Levine.PhysicalStarCircuits
open Anchor CutSpace PhysicalCutMasks PhysicalStarSections QuotientBridge
open RankSeven.Ambient (packed)
open GraphicMinor.Codes (Code vector)
open SpaceCensus

structure Relation where
  first : Fin 15
  rest : List (Fin 15)

def combination (column : Fin 15 → ℕ) (edges : List (Fin 15)) :=
  (edges.map column).foldr (· ^^^ ·) 0

def Relation.valid (w : Relation) (m : ℕ) (column : Fin 15 → ℕ) :=
  ((combination column (w.first::w.rest) &&& m)==0) &&
    w.rest.all (fun e => (column e &&& m) != (column w.first &&& m))

def Relation.inside (w : Relation) (c : ℕ) := c.testBit w.first.val && w.rest.all (fun e => c.testBit e.val)

private theorem combination_bit (column : Fin 15 → ℕ) (edges : List (Fin 15)) (j : ℕ) :
    (combination column edges).testBit j=((edges.map fun e => (column e).testBit j)).foldr Bool.xor false := by
  induction edges with
  | nil => simp [combination]
  | cons a l ih =>
    simpa only [combination,List.map_cons,List.foldr_cons,Nat.testBit_xor] using
      (congrArg (fun value : Bool => (column a).testBit j ^^ value) ih)

private theorem rest_zero {e : List (Fin 15)} {f : Fin 15 → Bool} (h : ∀ x∈e,f x=false) :
    (e.map f).foldr Bool.xor false=false := by
  induction e with
  | nil => rfl
  | cons x xs ih => simp [h x (List.mem_cons_self),ih (fun y hy => h y (List.mem_cons_of_mem _ hy))]

private theorem column_eq {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (small : m<2^(2^(r+4))) (column : Fin 15 → ℕ) (read : ∀ v (x : Code (r+4)),
      (column v).testBit x.val=decide (packed r k (vector x) (numbered v)≠0)) (a b : Fin 15)
    (same : sameColumn (LinearMap.range (cutMap i j)) (numbered a) (numbered b)) :
    (column a &&& m)=(column b &&& m) := by
  apply Nat.eq_of_testBit_eq
  intro x
  rw [Nat.testBit_and,Nat.testBit_and]
  cases h : m.testBit x
  · simp
  · have inside : x<2^(r+4) := by
      by_contra lo
      have z := Nat.testBit_lt_two_pow (small.trans_le (Nat.pow_le_pow_right (by decide) (Nat.le_of_not_gt lo)))
      rw [h] at z
      contradiction
    let t : Code (r+4) := ⟨x,inside⟩
    have eq := same _ ((rep t).mp h)
    rw [show x=t.val from rfl,read,read,eq]

/-- A single verified relation excludes all proposed stars containing
its listed edges. The same statement holds in arbitrary quotient rank. -/
theorem excludes {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (small : m<2^(2^(r+4))) (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (column : Fin 15 → ℕ)
    (read : ∀ v (x : Code (r+4)),(column v).testBit x.val=decide (packed r k (vector x) (numbered v)≠0))
    (w : Relation) (ok : w.valid m column=true) (c : ℕ) (inside : w.inside c=true) :
    ¬Admissible (LinearMap.range (cutMap i j)) (LowStarChart.star c) := by
  intro allowed
  obtain ⟨parity,separate⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨first,other⟩ := Bool.and_eq_true_iff.mp inside
  have starBit (e : Fin 15) (h : c.testBit e.val=true) : LowStarChart.star c (numbered e)=1 := by
    simpa [LowStarChart.star,numbered.symm_apply_apply,h]
  obtain ⟨y,hy,isolates⟩ := allowed (numbered w.first) (starBit w.first first)
  let equiv := cuts rep image rank
  let x := equiv.symm ⟨y,hy⟩
  have value : packed r k (vector x.val)=y := congrArg Subtype.val (equiv.apply_symm_apply ⟨y,hy⟩)
  have yes : (column w.first).testBit x.val.val=true := by
    rw [read,value]
    have hit := (isolates _ (starBit w.first first)).mpr (fun _ _ => rfl)
    simp [hit]
  have no (e : Fin 15) (he : e∈w.rest) : (column e).testBit x.val.val=false := by
    rw [read,value]
    have different := bne_iff_ne.mp (List.all_eq_true.mp separate e he)
    have notOne : y (numbered e)≠1 := by
      intro one
      have same := (isolates _ (starBit e (List.all_eq_true.mp other e he))).mp one
      exact different (column_eq rep small column read _ _ same).symm
    rcases Quotient.bit_cases (y (numbered e)) with zero|one
    · simp [zero]
    · contradiction
  have contradiction := congrArg (fun a : ℕ => a.testBit x.val.val) (beq_iff_eq.mp parity)
  simp only [Nat.testBit_and,Nat.zero_testBit,combination_bit,List.map_cons,List.foldr_cons,yes,
    rest_zero no,x.property,Bool.and_true,Bool.xor_false] at contradiction
  cases contradiction

end Levine.PhysicalStarCircuits
