import Levine.SevenProductRouting
import Levine.SevenProductRepresentativePrices
import Levine.Classification

/-! The weighted product bound for a pair of exceptional seven-hat charts. -/

namespace Levine.SevenProduct
open Anchor CutSpace FiniteGame
open scoped BigOperators Classical

theorem joint_of_seven_self {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (hT : Maximizes (halfRange hn g) T)
    (yHigh : 16/5<exterior (halfRange hn g) T y) (zHigh : 16/5<exterior (halfRange hn g) T z)
    (ya : OccursOnChart hn g T y signature) (za : OccursOnChart hn g T z signature) :
    Nonempty (JointCertificate hn g T y z) := by
  obtain ⟨A⟩ := chart_of_occurs hn g T y ya
  obtain ⟨B⟩ := chart_of_occurs hn g T z za
  obtain ⟨v,member,physical,aligned⟩ := high_survivor A B hT yHigh zHigh
  obtain ⟨i,hi⟩ := List.get_of_mem member
  let k : Fin 30 := ⟨i.val,by simpa only [survivor_count] using i.isLt⟩
  have eq : survivor k=v := hi
  rw [← eq] at physical aligned
  exact certificate_of_congruent_ledger A B hT k physical aligned (SymmetryData.prototype k)
    (Representatives.transport k) (Representatives.table k) (Representatives.verified k)

theorem productPrices : Classification.ProductPrices (fun k => k=0) := by
  rintro n hn g T hT y z hy hz ⟨k,rfl,ya⟩ ⟨j,rfl,za⟩
  exact joint_of_seven_self hn g T y z hT hy hz ya za

end Levine.SevenProduct
