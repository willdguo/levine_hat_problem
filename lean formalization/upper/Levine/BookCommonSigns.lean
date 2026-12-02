import Levine.BookHubAlignment
import Levine.BookWalshSigns

/-! The common original seven edges determine both the global reversal
and the old part of the Walsh shift for two arbitrary aligned books. -/

namespace Levine.BookPair

open Anchor CutSpace GraphRelabel QuotientBridge QuotientSymmetry
open scoped Classical

theorem common_book_signs {m : ℕ} (k l : Books.Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (Books.core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (Books.core l)).size ↪ Fin m)
    (aligned : CorePrices.aligned (Books.core k) (Books.core l) c d a b)
    (normal : SevenProduct.Code) (L R : Four ≃ₗ[Bit] Four)
    (level : ∀ w,Triangle.decode normal (L w)=w.2)
    (old : ∀ u : Three,L (u,0)=R (u,0)) :
    d.reverseAll=c.reverseAll ∧
      Books.Signs.CommonOld (Triangle.decode normal) (chartOffset c L) (chartOffset d R) := by
  apply offsets_except_one c d normal L R level old (c.basis (numbered 5).val).1
  intro u hu other
  let s := numbered.symm (pointAt c u hu)
  let t := numbered.symm (pointAt d u hu)
  have atSite (z : Change) : z.basis (pointAt z u hu).val=(u,0) := by
    have he := (points z.basis).apply_symm_apply (⟨(u,0),fun eq => hu (congrArg Prod.fst eq)⟩ : Point)
    exact congrArg Subtype.val he
  have hs : c.basis (numbered s).val=(u,0) := by rw [show numbered s=pointAt c u hu from numbered.apply_symm_apply _];exact atSite c
  have ht : d.basis (numbered t).val=(u,0) := by rw [show numbered t=pointAt d u hu from numbered.apply_symm_apply _];exact atSite d
  have leaf : s≠5 := by
    intro h
    rw [h] at hs
    exact other (congrArg Prod.fst hs).symm
  have h := Books.old_leaf_signs k l c d a b aligned s t (hs.trans ht.symm) (congrArg Prod.snd hs) leaf
  simpa only [s,t,numbered.apply_symm_apply] using h

end Levine.BookPair
