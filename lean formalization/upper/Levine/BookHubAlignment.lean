import Levine.BookHubGeometry

/-! On each old leaf edge the two physical charts identify the hub
and the leaf separately. Thus the local sign changes agree on at
least six of the seven nonzero old positions. -/

namespace Levine.Books

open Anchor CutSpace GraphRelabel Terminal AnchorDegrees QuotientBridge
open scoped Classical

/-- A test on the matched old edges returns the same size for every
physical hat, including hats occurring in just one of the two full charts. -/
theorem hub_transport {m : ℕ} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (aligned : CorePrices.aligned (core k) (core l) c d a b) (x : Fin m) :
    Hub.size (distinctNeighbors (Triangle.oldSlot c)) (on (Triangle.oldSlot c))
      (fun v => let e := (OldProfile.coreScreen (core k)).edge v; (a e.1,a e.2)) x =
    Hub.size (distinctNeighbors (Triangle.oldSlot d)) (on (Triangle.oldSlot d))
      (fun v => let e := (OldProfile.coreScreen (core l)).edge v; (b e.1,b e.2)) x := by
  let p := (Collision.point c).trans (Collision.point d).symm
  have same (v : Slot) : c.basis (numbered v).val=d.basis (numbered (p v)).val := by
    have eq : Collision.point d (p v)=Collision.point c v := (Collision.point d).apply_symm_apply _
    exact (congrArg Subtype.val eq).symm
  have ax := axis_of_aligned k l c d a b aligned
  simp only [distinctNeighbors,ax]
  apply Hub.transport p
  · intro v
    apply Bool.eq_iff_iff.mpr
    simp only [on,Bool.not_eq_true',Triangle.oldSlot_old,same v]
  · intro v hv
    have old := (Triangle.oldSlot_old c v).mp (by simpa only [on,Bool.not_eq_true'] using hv)
    have h := aligned v (p v) (same v) old
    cases hswap : c.swap (numbered v) != d.swap (numbered (p v)) <;>
      simp only [hswap,SevenProduct.swapEnds,Bool.false_eq_true,if_false,if_true,Prod.fst_swap,Prod.snd_swap] at h
    · exact Or.inl (Prod.ext h.1.symm h.2.symm)
    · exact Or.inr (Prod.ext h.2.symm h.1.symm)

theorem old_leaf_signs {m : ℕ} (k l : Kind) (c d : Change)
    (a : Fin (OldProfile.coreScreen (core k)).size ↪ Fin m)
    (b : Fin (OldProfile.coreScreen (core l)).size ↪ Fin m)
    (aligned : CorePrices.aligned (core k) (core l) c d a b) (u v : Slot)
    (same : c.basis (numbered u).val=d.basis (numbered v).val)
    (old : (c.basis (numbered u).val).2=0) (leaf : u≠5) :
    c.swap (numbered u)=d.swap (numbered v) := by
  have ou : on (Triangle.oldSlot c) u=true := by
    simpa only [on,Bool.not_eq_true'] using (Triangle.oldSlot_old c u).mpr old
  have ov : on (Triangle.oldSlot d) v=true := by
    rw [same] at old
    simpa only [on,Bool.not_eq_true'] using (Triangle.oldSlot_old d v).mpr old
  let e := (OldProfile.coreScreen (core k)).edge u
  let f := (OldProfile.coreScreen (core l)).edge v
  have htail : ¬2<hubSize k (Triangle.oldSlot c) e.2 := fun large => leaf ((hub_ends k _ _ ou).2.mp large)
  have hhead : 2<hubSize l (Triangle.oldSlot d) f.1 := (hub_ends l _ _ ov).1
  by_contra diff
  have neg : (c.swap (numbered u) != d.swap (numbered v))=true := bne_iff_ne.mpr diff
  have landed : b f.1=a e.2 := by
    have h := (aligned u v same old).1
    simpa only [neg,SevenProduct.swapEnds,if_true,Prod.fst_swap,e,f] using h
  have eq := hub_transport k l c d a b aligned (a e.2)
  rw [Hub.place a,←landed,Hub.place b] at eq
  change hubSize k (Triangle.oldSlot c) e.2=hubSize l (Triangle.oldSlot d) f.1 at eq
  exact htail (eq.symm ▸ hhead)

end Levine.Books
