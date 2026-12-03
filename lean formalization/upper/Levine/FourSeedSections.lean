import Levine.FourSeedCharts
import Levine.FourSeedAssignments

namespace Levine.FourSeed
open Anchor CutSpace QuotientBridge

private def character (t : Fin 16) (a : ℕ) :=
  if a=0 then false else (Quotient.simplexMask t.val).testBit (a-1)

private theorem character_add_aux : ∀ t a b : Fin 16,character t (a.val ^^^ b.val)=
    (character t a.val ^^ character t b.val) := by decide +kernel

private theorem character_add (t : Fin 16) {a b : ℕ} (ha : a<16) (hb : b<16) :
    character t (a ^^^ b)=(character t a ^^ character t b) := character_add_aux t ⟨a,ha⟩ ⟨b,hb⟩

private theorem character_gate (t : Fin 16) (b : Bool) (a : ℕ) :
    character t (if b then a else 0)=(b && character t a) := by cases b <;> simp [character]

private theorem simplex_read {h : ℕ} {seed : Seed → Fin 15} {target : Fin 15}
    (slot : target.val+1=combine h (fun a => (seed a).val+1)) (t : Fin 16) :
    readsRow (Quotient.simplexMask t.val) h seed target=true := by
  let edge := fun a : Seed => if h.testBit a.val then (seed a).val+1 else 0
  have small (a : Seed) : edge a<2^4 := by unfold edge; split <;> omega
  have eq (a : Fin 15) : character t (a.val+1)=(Quotient.simplexMask t.val).testBit a.val := by
    simp [character]
  apply beq_iff_eq.mpr
  rw [←eq target,slot]
  change character t (edge 0 ^^^ edge 1 ^^^ edge 2 ^^^ edge 3)=_
  rw [character_add _ (Nat.xor_lt_two_pow (Nat.xor_lt_two_pow (small 0) (small 1)) (small 2)) (small 3),
    character_add _ (Nat.xor_lt_two_pow (small 0) (small 1)) (small 2),character_add _ (small 0) (small 1)]
  simp only [edge,character_gate,eq,mixBool]
  rfl

/-- Bit `u` records when the four-term column relation holds on each listed quotient-basis row. -/
def sectionMask (rows : List ℕ) (seed : Seed → Fin 15) (slot : Nonzero → Fin 15) :=
  mask (fun u : Nonzero => rows.all (fun r => readsRow (Quotient.sectionMask r) (u.val+1) seed (slot u)))

/-- In a formal basis, slot `u` carries the bitwise combination `u+1` of the four seed
labels. The only remaining column tests are on the packed quotient basis. -/
theorem column_relations_of_sections {n k : ℕ} (i j : Point → Fin n) (q : Fin k → Coordinates)
    (spans : LinearMap.range (coordinates.comp (cutMap i j)) ≤ Submodule.span Bit (Set.range q))
    (seed : Seed → Fin 15) (slot : Nonzero → Fin 15)
    (labels : ∀ u : Nonzero,(slot u).val+1=combine (u.val+1) (fun a => (seed a).val+1))
    (rows : List ℕ) (members : ∀ a,Quotient.encode (q a)∈rows) :
    ColumnRelations (LinearMap.range (cutMap i j) ⊔ LinearMap.range FourSubspaces.simplex)
      (numbered ∘ seed) (numbered ∘ slot) (sectionMask rows seed slot) := by
  apply column_relations_of_rows i j q spans seed slot _
  · exact fun u _ t => simplex_read (labels u) t
  · intro u inJ t
    have h : rows.all (fun r => readsRow (Quotient.sectionMask r) (u.val+1) seed (slot u))=true :=
      (mask_read _ u).symm.trans inJ
    exact List.all_eq_true.mp h _ (members t)

/-- The finite obstruction applied directly to a packed quotient basis and its physical
edge assignment. No bound on the number of additional observed hats is needed. -/
theorem forced_packed_sections {n k : ℕ} (i j : Point → Fin n) (nonloop : ∀ v,i v≠j v)
    (q : Fin k → Coordinates)
    (spans : LinearMap.range (coordinates.comp (cutMap i j)) ≤ Submodule.span Bit (Set.range q))
    (seed : Seed → Fin 15) (slot : Nonzero → Fin 15)
    (labels : ∀ u : Nonzero,(slot u).val+1=combine (u.val+1) (fun a => (seed a).val+1))
    (rows : List ℕ) (members : ∀ a,Quotient.encode (q a)∈rows)
    (forced : ∀ c∈assignments (sectionMask rows seed slot),kernel c≠1) :
    ∃ c∈assignments (sectionMask rows seed slot),∃ u∈circuits (kernel c),
      Circuit i j (numbered ∘ seed) (u.val+1) :=
  forced_of_assignments nonloop le_sup_left (column_relations_of_sections i j q spans seed slot labels rows members) forced

end Levine.FourSeed
