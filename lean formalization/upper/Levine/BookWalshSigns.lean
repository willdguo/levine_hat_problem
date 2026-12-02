import Levine.BookRealization

/-! The value of a Walsh character times one global sign on five of
the seven nonzero old directions determines both its old restriction
and the global sign. The physical book hubs supply at least six such
comparisons. -/

namespace Levine.BookPair

open Anchor CutSpace Finset GraphRelabel QuotientBridge QuotientSymmetry SevenProduct
open scoped Classical

/-- The actual coordinate in a chart labeling the original old direction. -/
def pointAt (c : Change) (u : Three) (hu : u≠0) : Point :=
  (points c.basis).symm ⟨(u,0),fun h => hu (congrArg Prod.fst h)⟩

theorem pointAt_eq (c : Change) {u : Three} (hu : u≠0) (v : Point) (h : c.basis v.val=(u,0)) :
    pointAt c u hu=v := by
  apply Subtype.ext
  change c.basis.symm (u,0)=v.val
  rw [←h,c.basis.symm_apply_apply]

def oldSite (i : Fin 7) : Three := AnchorPrice.threeEquiv ⟨i.val+1,by omega⟩

theorem oldSite_ne : ∀ i : Fin 7,oldSite i≠0 := by decide +kernel

def agreements (c d : Change) : Finset (Fin 7) := univ.filter fun i =>
  c.swap (pointAt c (oldSite i) (oldSite_ne i))=d.swap (pointAt d (oldSite i) (oldSite_ne i))

def oldOffset (c : Change) : Books.Signs.Label := (linear c.offset).comp c.basis.symm.toLinearMap

private def signAt (r : Code) (rev : Bool) (i : Fin 7) : Bool := SevenHat.oddDot r.val (i.val+1) != rev

private theorem swap_read (c : Change) (i : Fin 7) :
    c.swap (pointAt c (oldSite i) (oldSite_ne i))=signAt (SevenPhysical.label (oldOffset c)) c.reverseAll i := by
  have eval :=  (by decide +kernel : ∀ (r : Code) (i : Fin 7),
    decide (Triangle.decode r (oldSite i,0)≠0)=SevenHat.oddDot r.val (i.val+1)) (SevenPhysical.label (oldOffset c)) i
  rw [Triangle.decode_label] at eval
  exact congrArg (fun x : Bool => x != c.reverseAll) eval

private theorem five_determine : ∀ (r s : Code) (b d : Bool),
    5≤(univ.filter fun i : Fin 7 => signAt r b i=signAt s d i).card →
    d=b ∧ ∀ u : Three,Triangle.decode r (u,0)=Triangle.decode s (u,0) := by decide +kernel

/-- It is enough for any five nonzero original old directions to
retain their orientations across the two charts. -/
theorem walsh_of_five (c d : Change) (many : 5≤(agreements c d).card) :
    d.reverseAll=c.reverseAll ∧ ∀ u : Three,oldOffset c (u,0)=oldOffset d (u,0) := by
  unfold agreements at many
  simp only [swap_read] at many
  exact (by simpa only [Triangle.decode_label] using five_determine _ _ _ _ many)

/-- Form directly furnished by the book hub comparison. The omitted
original old vector can be zero or any one of the seven old positions. -/
theorem walsh_except_one (c d : Change) (e : Three)
    (same : ∀ (u : Three) (hu : u≠0),u≠e → c.swap (pointAt c u hu)=d.swap (pointAt d u hu)) :
    d.reverseAll=c.reverseAll ∧ ∀ u : Three,oldOffset c (u,0)=oldOffset d (u,0) := by
  apply walsh_of_five
  have count := (by decide +kernel : ∀ e : Three,5≤(univ.filter fun i : Fin 7 => oldSite i≠e).card) e
  apply count.trans (card_le_card ?_)
  intro i hi
  exact mem_filter.mpr ⟨mem_univ _,same (oldSite i) (oldSite_ne i) (mem_filter.mp hi).2⟩

/-- Both orientation hypotheses of `realizesOfMatches` follow from
one agreement test on the old physical directions, in any common
old basis and with independently chosen exterior lifts. -/
theorem offsets_except_one (c d : Change) (a : Code) (L R : Four ≃ₗ[Bit] Four)
    (level : ∀ w,Triangle.decode a (L w)=w.2) (old : ∀ u : Three,L (u,0)=R (u,0)) (e : Three)
    (same : ∀ (u : Three) (hu : u≠0),u≠e → c.swap (pointAt c u hu)=d.swap (pointAt d u hu)) :
    d.reverseAll=c.reverseAll ∧ Books.Signs.CommonOld (Triangle.decode a) (chartOffset c L) (chartOffset d R) := by
  obtain ⟨rev,form⟩ := walsh_except_one c d e same
  refine ⟨rev,fun v => ?_⟩
  let u := (Books.Signs.oldEquiv _ L level).symm v
  have left : L (u,0)=v.val := congrArg Subtype.val ((Books.Signs.oldEquiv _ L level).apply_symm_apply v)
  have right : R (u,0)=v.val := (old u).symm.trans left
  change oldOffset c (L.symm v.val)=oldOffset d (R.symm v.val)
  calc
    _ = oldOffset c (u,0) := by rw [←left,L.symm_apply_apply]
    _ = oldOffset d (u,0) := form u
    _ = _ := by rw [←right,R.symm_apply_apply]

end Levine.BookPair
