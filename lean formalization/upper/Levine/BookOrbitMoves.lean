import Levine.BookNormalizedFrames
import Levine.BookRealization

/-! The canonical book search changes the three-bit pair indices and
renames the hats. Such a move preserves the price problem when its two
changes on the old hyperplane agree. -/

namespace Levine.BookPair

open Anchor CutSpace GraphRelabel QuotientBridge SevenProduct
open scoped Classical

private def pairName (t : Fin 7) : Three := AnchorPrice.threeEquiv ⟨t.val+1,by omega⟩

private noncomputable def nzPairs : Fin 7 ≃ {x : Three // x≠0} :=
  Equiv.ofBijective (fun t => ⟨pairName t,(by decide : ∀ i : Fin 7,pairName i≠0) t⟩) (by decide +kernel)

noncomputable def rotateIndex (U : Three ≃ₗ[Bit] Three) : Fin 7 ≃ Fin 7 :=
  nzPairs.trans ((U.toEquiv.subtypeEquiv (fun x => (U.map_ne_zero_iff (x:=x)).symm)).trans nzPairs.symm)

theorem index_value (U : Three ≃ₗ[Bit] Three) (t : Fin 7) :
    pairName (rotateIndex U t)=U (pairName t) := by
  have eq := nzPairs.apply_symm_apply
    ((U.toEquiv.subtypeEquiv (fun x => (U.map_ne_zero_iff (x:=x)).symm)) (nzPairs t))
  exact congrArg Subtype.val eq

theorem rotate_dir (U : Three ≃ₗ[Bit] Three) (t : Fin 7) (b : Bool) :
    Books.rotatePairs U (pointOfNat (dir t b).val)=pointOfNat (dir (rotateIndex U t) b).val := by
  apply Books.pairView.injective
  simp only [Books.rotatePairs,LinearEquiv.trans_apply,LinearEquiv.apply_symm_apply,dir,
    Books.view_direction,LinearEquiv.prodCongr_apply,LinearEquiv.refl_apply]
  exact Prod.ext (index_value U t).symm rfl

/-- A move maps slots and vertices of a representative into another
numbering of the same two graphs. It includes all seven leaf weights. -/
structure ChartMove (C D : Chart) (src dst : ℕ) (h : Fin (src+1) ↪ Fin (dst+1)) (U : Three ≃ₗ[Bit] Three) : Prop where
  weights : ∀ t,D.weight (rotateIndex U t)=C.weight t
  ends : ∀ t b,D.testEdge dst (rotateIndex U t) b=(C.testEdge src t b).map h h

noncomputable def ChartMatch.transport {m k c L sites C D src dst} {h : Fin (src+1) ↪ Fin (dst+1)}
    {e : Fin (dst+1) ↪ Fin m} {U : Three ≃ₗ[Bit] Three}
    (M : ChartMove C D src dst h U) (P : ChartMatch k c L sites D dst e) :
    ChartMatch k c (L.trans (Books.rotatePairs U).symm) sites C src (h.trans e) where
  pairs := (rotateIndex U).trans P.pairs
  weights t := (P.weights _).trans (M.weights t)
  points t b := by
    change (Books.rotatePairs U).symm (L (c.basis (pointOfNat (dir (P.pairs (rotateIndex U t)) b).val)))=_
    rw [P.points,←rotate_dir,LinearEquiv.symm_apply_apply]
  edges t b := by
    change (physicalEdge k (P.pairs (rotateIndex U t)) b).map sites sites=_
    rw [P.edges,M.ends]
    rfl

structure DiagramMove (C D : Diagram) where
  hats : Fin C.count ↪ Fin D.count
  left : Three ≃ₗ[Bit] Three
  right : Three ≃ₗ[Bit] Three
  leftMatch : ChartMove C.left D.left C.last D.last hats left
  rightMatch : ChartMove C.right D.right C.last D.last hats right
  height : ∀ v,Triangle.decode (normal C.axis) ((Books.rotatePairs left).symm v)=Triangle.decode (normal D.axis) v
  old : ∀ v,Triangle.decode (normal D.axis) v=0 → (Books.rotatePairs left).symm v=(Books.rotatePairs right).symm v

/-- For any aligned physical pair, a move supplies the coordinate, sign,
and score transport to its orbit representative. The weights at every
outside product edge are covered by the resulting realization. -/
noncomputable def DiagramMove.realization {C D : Diagram} (move : DiagramMove C D)
    {m k l} (c d : Change) (a : Sites k ↪ Fin m) (b : Sites l ↪ Fin m)
    (al : CorePrices.aligned (Books.core k) (Books.core l) c d a b) (e : Fin D.count ↪ Fin m)
    (L R : Four ≃ₗ[Bit] Four) (height : ∀ w,Triangle.decode (normal D.axis) (L w)=w.2)
    (old : ∀ u : Three,L (u,0)=R (u,0))
    (P : ChartMatch k c L a D.left D.last e) (Q : ChartMatch l d R b D.right D.last e) :
    let p := CorePrices.corePrice (Books.core k)
    let q := CorePrices.corePrice (Books.core l)
    Realizes C (q.m.normalWeight*p.m.normalWeight)
      (fun w s => (q.m.normalWeight:ℤ)*p.readScore (Gauge.ofChange c) a w s)
      (fun w s => (p.m.normalWeight:ℤ)*q.readScore (Gauge.ofChange d) b w s) := by
  let L' := L.trans (Books.rotatePairs move.left).symm
  let R' := R.trans (Books.rotatePairs move.right).symm
  have level (w : Four) : Triangle.decode (normal C.axis) (L' w)=w.2 := (move.height _).trans (height w)
  have common (u : Three) : L' (u,0)=R' (u,0) := by
    change (Books.rotatePairs move.left).symm (L (u,0))=(Books.rotatePairs move.right).symm (R (u,0))
    rw [←old u]
    exact move.old _ (height (u,0))
  have signs := common_book_signs k l c d a b al (normal C.axis) L' R' level common
  exact realizesOfMatches C _ _ c d a b (move.hats.trans e) L' R' level common
    (P.transport move.leftMatch) (Q.transport move.rightMatch) signs.1 signs.2

end Levine.BookPair
