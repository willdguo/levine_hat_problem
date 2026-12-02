import Levine.MixedWordChecks

/-! To read a word on selected hats, its bits may be compared directly
with the proposed local word. This avoids recomputing the binary index
of a tuple through the general finite-product enumeration. -/

namespace Levine.Mixed

open CorePrices FiniteGame
open SevenProduct (Code State first second sampleWord)
open private eligible perWord from Levine.MixedWordChecks

set_option maxHeartbeats 2500000
set_option maxRecDepth 16384

private theorem index_of_bits {k m : ℕ} (comp : Bool) (e : Fin k → Fin m) (w candidate : ℕ)
    (bound : candidate < 2^k)
    (read : ∀ i : Fin k,candidate.testBit i.val=(if comp then !(w.testBit (e i).val) else w.testBit (e i).val)) :
    (digitsRead comp e (sampleWord m w)).val=candidate := by
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases h : j<k
  · exact (GraphPrice.binary_bit _ (⟨j,h⟩ : Fin k)).trans (read ⟨j,h⟩).symm
  · have le : 2^k≤2^j := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow ((digitsRead comp e (sampleWord m w)).isLt.trans_le le),
      Nat.testBit_lt_two_pow (bound.trans_le le)]

private theorem left_code (v : Layout) (w : ℕ) :
    (digitsRead v.P.complement v.a (sampleWord v.width w)).val=w%128 := by
  apply index_of_bits _ _ _ _ (Nat.mod_lt _ (by decide))
  intro i
  change (w%2^7).testBit i.val=w.testBit i.val
  rw [Nat.testBit_mod_two_pow,decide_eq_true (show i.val<7 from i.isLt),Bool.true_and]

def localPosition (hat extra i : ℕ) := ((hat >>> (5*i))%32)%(7+extra)

def quickTicket (size leftWeight rightWeight : ℕ) (p : Placement) (sample : ℕ×ℕ) (X Y : WordLoss) : Bool :=
  (p.leftRead==X.frame) && (sample.1%128==X.word) && (p.rightRead==Y.frame) &&
    decide (Y.word<2^size) && (List.range size).all (fun j =>
      Y.word.testBit j == (if p.reverse then !(sample.1.testBit (localPosition p.hats p.extra j))
        else sample.1.testBit (localPosition p.hats p.extra j))) &&
    (List.range 8).all (fun i => decide (sample.2 ≤ leftWeight*((X.losses >>> (12*i))%4096) +
      rightWeight*((Y.losses >>> (12*i))%4096)))

theorem ticket_of_quick {k : Fin 10} (p : Placement) (sample : ℕ×ℕ) (X Y : WordLoss)
    {size leftWeight rightWeight : ℕ} (hk : (OldProfile.coreScreen k).size=size)
    (hw : (corePrice k).m.normalWeight=leftWeight) (hz : (corePrice 0).m.normalWeight=rightWeight)
    (ok : quickTicket size leftWeight rightWeight p sample X Y=true) : ticket (p.on k) sample X Y=true := by
  subst size
  subst leftWeight
  subst rightWeight
  simp only [quickTicket,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨⟨one,lw⟩,two⟩,bound⟩,bits⟩,cost⟩ := ok
  let v := p.on k
  have right : (digitsRead v.Q.complement v.b (sampleWord v.width sample.1)).val=Y.word := by
    apply index_of_bits _ _ _ _ bound
    intro i
    exact beq_iff_eq.mp (List.all_eq_true.mp bits i.val (List.mem_range.mpr i.isLt))
  change ticket v sample X Y=true
  simp only [ticket,Bool.and_eq_true,beq_iff_eq]
  refine ⟨⟨⟨⟨one,(left_code v _).trans lw⟩,two⟩,right⟩,?_⟩
  exact List.all_eq_true.mpr (fun i _ => List.all_eq_true.mp cost i.val (List.mem_range.mpr i.isLt))

def quickRow (size lw rw : ℕ) (L R : ℕ → WordLoss) (row : Entry) (packed : ℕ) : Bool :=
  (List.finRange row.2.length).all fun j =>
    let ids := ticketIndex packed j.val
    quickTicket size lw rw row.1 row.2[j] (L ids.1) (R ids.2)

def checkBudget (k : Fin 10) (row : Entry) : Bool := decide (eligible (row.1.on k) row.2)

theorem group_of_quick {k : Fin 10} (P : ScoreTable 0) (Q : ScoreTable k) (L R : ℕ→WordLoss)
    (lh : ∀ i,(L i).test P=true) (rh : ∀ i,(R i).test Q=true)
    (size lw rw : ℕ) (hsize : (OldProfile.coreScreen k).size=size)
    (hl : (corePrice k).m.normalWeight=lw) (hr : (corePrice 0).m.normalWeight=rw)
    (rows : List Entry) (tickets : List ℕ) (budget : rows.all (checkBudget k)=true)
    (test : (List.finRange rows.length).all (fun i => quickRow size lw rw L R rows[i] (tickets[i.val]?.getD 0))=true) :
    rows.all (valid P Q)=true := by
  apply group_of_tickets P Q L R lh rh rows tickets
  apply List.all_eq_true.mpr
  intro i _
  let row : Entry := rows[i]
  let packed := tickets[i.val]?.getD 0
  change (checkBudget k row && (List.finRange row.2.length).all (perWord (row.1.on k) row.2 L R packed)) = true
  have mem : row ∈ rows := List.mem_iff_get.mpr ⟨i,rfl⟩
  refine Bool.and_eq_true_iff.mpr ⟨List.all_eq_true.mp budget row mem,?_⟩
  have ok := List.all_eq_true.mp test i (List.mem_finRange i)
  apply List.all_eq_true.mpr
  intro j hj
  let ids := ticketIndex packed j.val
  exact ticket_of_quick row.1 row.2[j] (L ids.1) (R ids.2) hsize hl hr (List.all_eq_true.mp ok j hj)

end Levine.Mixed
