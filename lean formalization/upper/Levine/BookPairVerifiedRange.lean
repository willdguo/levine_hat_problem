import Levine.BookPairArithmetic

/-! Different exact arithmetic representations may certify intervals of
the same ledger. Both routes pay the ticket at its original index. -/
namespace Levine.BookPair.Arithmetic
open PriceSearch

def paidWindow (D : Diagram) (L : PriceLedger) (step k : ℕ) : Prop :=
  ∀ j : Fin step, let t := L.ticket (wrap L (step*k+j.val))
    Supported D t.terms t.price t.ceiling

theorem paid_of_window (D : Diagram) (L : PriceLedger) (step k : ℕ) (h : window D L step k=true) :
    paidWindow D L step k := by
  intro j
  have hit := List.all_eq_true.mp h j.val (List.mem_range.mpr j.isLt)
  unfold ticket at hit
  exact Block.passes_sound _ _ _ _ hit

theorem supports_of_paid (D : Diagram) (L : PriceLedger) (step count : ℕ) (pos : 0<step)
    (size : L.ticketCount≤step*count) (rows : ∀ k : Fin count,paidWindow D L step k.val)
    (i : Fin L.ticketCount) : Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling := by
  let k : Fin count := ⟨i.val/step,(Nat.div_lt_iff_lt_mul pos).mpr (by
    rw [Nat.mul_comm];exact i.isLt.trans_le size)⟩
  have h := rows k ⟨i.val%step,Nat.mod_lt _ pos⟩
  have e : step*k.val+i.val%step=i.val := by simp [k,Nat.div_add_mod]
  have z : wrap L i.val=i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
  simpa only [e,z] using h

end Levine.BookPair.Arithmetic
