import Levine.BookRotationCodes

/-! A certificate for a change of diagram consists of the two three-bit
rotations and a list of vertex images. Its tests inspect only the old
directions, seven weights, and fourteen edges of each book. -/

namespace Levine.BookPair

open Anchor CutSpace QuotientBridge
open scoped Classical

namespace RotationCode

private def level (a : Fin 3) (t : Fin 8) (b : Bool) : Bool :=
  SevenHat.oddDot (normal a).val (Books.direction t b).val

private theorem level_point : ∀ a t b,Triangle.decode (normal a) (pointOfNat (Books.direction t b).val)=
    (if level a t b then 1 else 0) := by decide +kernel

private theorem directions : ∀ v : Four, ∃ t : Fin 8, ∃ b : Bool,
    pointOfNat (Books.direction t b).val=v := by decide +kernel

theorem rotate_code (r : RotationCode) (h : r.Valid) (t : Fin 8) (b : Bool) :
    Books.rotatePairs (r.equiv h) (pointOfNat (Books.direction t b).val)=
      pointOfNat (Books.direction (r.act t) b).val := by
  rw [Books.rotate_direction]
  change pointOfNat (Books.direction (AnchorPrice.threeEquiv.symm (r.linear (AnchorPrice.threeEquiv t))) b).val=_
  rw [←r.read,Equiv.symm_apply_apply]

def frameTest (c d : Fin 3) (l r : RotationCode) : Bool :=
  (List.finRange 8).all fun t => [false,true].all fun b =>
    (level d (l.act t) b == level c t b) && (level d (l.act t) b || l.act t == r.act t)

theorem frame_of_test {c d : Fin 3} {l r : RotationCode} (hl : l.Valid) (hr : r.Valid)
    (test : frameTest c d l r=true) :
    (∀ v,Triangle.decode (normal c) ((Books.rotatePairs (l.equiv hl)).symm v)=Triangle.decode (normal d) v) ∧
    ∀ v,Triangle.decode (normal d) v=0 →
      (Books.rotatePairs (l.equiv hl)).symm v=(Books.rotatePairs (r.equiv hr)).symm v := by
  have rows (t : Fin 8) (b : Bool) := Bool.and_eq_true_iff.mp
    (List.all_eq_true.mp (List.all_eq_true.mp test t (List.mem_finRange t)) b (by cases b <;> simp))
  let L := Books.rotatePairs (l.equiv hl)
  let R := Books.rotatePairs (r.equiv hr)
  have level_eq (w : Four) : Triangle.decode (normal d) (L w)=Triangle.decode (normal c) w := by
    obtain ⟨t,b,rfl⟩ := directions w
    rw [show L=Books.rotatePairs (l.equiv hl) by rfl,rotate_code,level_point,level_point,beq_iff_eq.mp (rows t b).1]
  have shared (w : Four) (hv : Triangle.decode (normal d) (L w)=0) : R w=L w := by
    obtain ⟨t,b,rfl⟩ := directions w
    change Books.rotatePairs (r.equiv hr) _=Books.rotatePairs (l.equiv hl) _
    rw [rotate_code,rotate_code]
    have ev : ∀ z : Bool,(if z then (1 : Bit) else 0)=0 → z=false := by decide
    rw [show L=Books.rotatePairs (l.equiv hl) by rfl,rotate_code,level_point] at hv
    have no := ev _ hv
    have same : l.act t=r.act t := by simpa only [no,Bool.false_or,beq_iff_eq] using (rows t b).2
    rw [same]
  refine ⟨fun v => ?_,fun v hv => ?_⟩
  · simpa only [LinearEquiv.apply_symm_apply] using (level_eq (L.symm v)).symm
  · apply R.injective
    rw [R.apply_symm_apply,shared (L.symm v) (by rwa [L.apply_symm_apply]),L.apply_symm_apply]

end RotationCode

def embeddingName (src dst data : ℕ) (i : Fin (src+1)) : Fin (dst+1) :=
  Fin.ofNat (dst+1) ((data >>> (5*i.val))%32)

def chartTest (C D : Chart) (p q e : ℕ) (r : RotationCode) : Bool :=
  (List.finRange 7).all fun t =>
    (C.weight t == D.weight (r.pair t)) && [false,true].all fun b =>
      ((C.testEdge p t b).map (embeddingName p q e) (embeddingName p q e) == D.testEdge q (r.pair t) b)

theorem ChartMove.of_test {C D : Chart} {p q e : ℕ} {r : RotationCode} (hr : r.Valid)
    (hi : Function.Injective (embeddingName p q e)) (test : chartTest C D p q e r=true) :
    ChartMove C D p q ⟨embeddingName p q e,hi⟩ (r.equiv hr) := by
  have row (t : Fin 7) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp test t (List.mem_finRange t))
  constructor
  · intro t
    rw [←r.pair_eq hr]
    exact (beq_iff_eq.mp (row t).1).symm
  · intro t b
    rw [←r.pair_eq hr]
    exact (beq_iff_eq.mp (List.all_eq_true.mp (row t).2 b (by cases b <;> simp))).symm

noncomputable def DiagramMove.of_checks {C D : Diagram} (l r : RotationCode) (e : ℕ)
    (hl : l.Valid) (hr : r.Valid) (hi : Function.Injective (embeddingName C.last D.last e))
    (hf : RotationCode.frameTest C.axis D.axis l r=true)
    (left : chartTest C.left D.left C.last D.last e l=true)
    (right : chartTest C.right D.right C.last D.last e r=true) : DiagramMove C D where
  hats := ⟨embeddingName C.last D.last e,hi⟩
  left := l.equiv hl
  right := r.equiv hr
  leftMatch := ChartMove.of_test hl hi left
  rightMatch := ChartMove.of_test hr hi right
  height := (RotationCode.frame_of_test hl hr hf).1
  old := (RotationCode.frame_of_test hl hr hf).2

end Levine.BookPair
