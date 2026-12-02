import Levine.SevenProductSingle
import Levine.SevenProductPriceKernel

/-! The single-edge envelope and the full group test establish the
same integer estimate. A price record uses the less expensive test
precisely when its group has one edge. -/

namespace Levine.SevenProduct

theorem Ray.fast_sound (r : Ray) (k : Fin 30) (ok : r.fastPasses k=true) :
    2≤r.price ∧ 5*(2^(11-hats r.extra):ℤ)*r.upperSum k-1792*(r.price:ℤ)*2048≤r.ceiling := by
  cases h : r.terms with
  | nil => exact r.sound k (by simpa only [fastPasses,h] using ok)
  | cons t rest =>
    cases rest with
    | nil => exact Single.sound r k t h (by simpa only [fastPasses,h] using ok)
    | cons v l => exact r.sound k (by simpa only [fastPasses,h] using ok)

theorem Ticket.fastValid_sound (k : Fin 30) (t : Ticket) (h : t.fastValid k=true) : t.Valid k := by
  simp only [fastValid,Bool.and_eq_true,beq_iff_eq] at h
  exact ⟨h.1,t.ray.fast_sound k h.2⟩

end Levine.SevenProduct
