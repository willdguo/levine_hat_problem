import Levine.BookPairProjectedPhysical
import Levine.BookPairProjectedBatch

/-! An interval of compressed arithmetic pays all original physical
tickets in the same interval. -/
namespace Levine.BookPair.Projected
open PriceSearch

private theorem batch_point (n : ℕ) (a : Fin 3) (base : ℤ) (L : PriceLedger) (step start count : ℕ)
    (ok : batch n a base L step start count=true) (i : Fin count) :
    window n a base L step (start+i.val)=true := by
  induction count with
  | zero => exact Fin.elim0 i
  | succ c ih =>
    obtain ⟨old,next⟩ := Bool.and_eq_true_iff.mp ok
    by_cases hi : i.val<c
    · exact ih old ⟨i.val,hi⟩
    · have eq : i.val=c := by omega
      rw [eq]
      exact next

theorem paidWindow_of_batch (D : Diagram) (L : PriceLedger) (n : ℕ) (a : Fin 3)
    (base : ℤ) (x : ℕ) (hn : D.count=n) (ha : D.axis=a)
    (hb : base=baseline n x) (model : Bounded D x)
    (step start count : ℕ) (ok : batch n a base L step start count=true) (i : Fin count) :
    Arithmetic.paidWindow D L step (start+i.val) := by
  subst n a base
  have single := batch_point D.count D.axis _ L _ _ _ ok i
  intro j
  have hit := List.all_eq_true.mp single j.val (List.mem_range.mpr j.isLt)
  exact supported D _ x model hit

end Levine.BookPair.Projected
