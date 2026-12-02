import Levine.BookPairBulkCheck
import Levine.BookPairPriceLedger

/-! A closed test applies the physical support theorem to exactly the
ticket decoded by the verified search ledger. The final interval can
wrap around and recheck a few earlier tickets. -/
namespace Levine.BookPair.Arithmetic
open PriceSearch

private theorem count_pos (L : PriceLedger) : 0<L.ticketCount := by
  unfold PriceLedger.ticketCount PriceLedger.singleWidth
  positivity

def wrap (L : PriceLedger) (j : ℕ) : Fin L.ticketCount := ⟨j%L.ticketCount,Nat.mod_lt _ (count_pos L)⟩

def ticket (D : Diagram) (L : PriceLedger) (k : ℕ) : Bool :=
  let t := L.ticket (wrap L k)
  Block.passes D t.terms t.price t.ceiling

def window (D : Diagram) (L : PriceLedger) (step j : ℕ) : Bool :=
  (List.range step).all (fun i => ticket D L (step*j+i))

theorem supported_of_windows (D : Diagram) (L : PriceLedger) (step batches : ℕ)
    (positive : 0<step) (amount : L.ticketCount≤step*batches)
    (tested : ∀ j : Fin batches,window D L step j.val=true) (i : Fin L.ticketCount) :
    Supported D (L.ticket i).terms (L.ticket i).price (L.ticket i).ceiling := by
  let j : Fin batches := ⟨i.val/step,(Nat.div_lt_iff_lt_mul positive).mpr (by
    rw [Nat.mul_comm];exact i.isLt.trans_le amount)⟩
  have yes := List.all_eq_true.mp (tested j) (i.val%step) (List.mem_range.mpr (Nat.mod_lt _ positive))
  have eq : step*j.val+i.val%step=i.val := by simp [j,Nat.div_add_mod]
  rw [eq] at yes
  unfold ticket at yes
  have cast : wrap L i.val=i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
  simp only [cast] at yes
  exact Block.passes_sound _ _ _ _ yes

end Levine.BookPair.Arithmetic
