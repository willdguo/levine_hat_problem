import Levine.BookPairDiagram
import Levine.BookPriceSigns

/-! Match a weighted physical book with a normalized diagram. The
matching data only name the seven pairs and their vertices and directions.
The factor `42` in the score identity follows from the physical dual. -/

namespace Levine.BookPair

open Anchor CutSpace FiniteGame QuotientBridge SevenProduct
open scoped BigOperators Classical

abbrev axisIndex (a : Fin 3) : Fin 15 := ⟨a.val,by omega⟩

def bookEnd (k : Books.Kind) (t : Fin 7) (b : Bool) : ℕ × ℕ :=
  if b then (0,(Books.leaves k t).2) else (1,(Books.leaves k t).1)

def rawSlot (t : Fin 7) (b : Bool) : Fin 15 := if b then ![6,1,2,13,14,9,10] t else ![0,3,4,7,8,11,12] t

private def unpair : Option (Fin 7 × Bool) → Fin 15
  | none => 5
  | some (t,b) => rawSlot t b

private def pairEquiv : Option (Fin 7 × Bool) ≃ Fin 15 where
  toFun := unpair
  invFun := Books.pairOf
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private theorem pair_data : ∀ (k : Books.Kind) (t : Fin 7) (b : Bool),
    Books.edge k (rawSlot t b)=bookEnd k t b ∧ Books.weight k (rawSlot t b)=Books.pairWeight k t ∧
    (rawSlot t b).val+1=(dir t b).val := by decide +kernel

private theorem end_small : ∀ (k : Books.Kind) (t : Fin 7) (b : Bool),
    (bookEnd k t b).1<(OldProfile.coreScreen (Books.core k)).size ∧
    (bookEnd k t b).2<(OldProfile.coreScreen (Books.core k)).size := by decide +kernel

abbrev Sites (k : Books.Kind) := Fin (OldProfile.coreScreen (Books.core k)).size

def physicalEdge (k : Books.Kind) (t : Fin 7) (b : Bool) : Sites k × Sites k :=
  (⟨(bookEnd k t b).1,(end_small k t b).1⟩,⟨(bookEnd k t b).2,(end_small k t b).2⟩)

def Chart.testEdge (C : Chart) (last : ℕ) (t : Fin 7) (b : Bool) : Fin (last+1) × Fin (last+1) :=
  if b then (C.hat last 0,C.hat last (2*(t.val+1)+1)) else (C.hat last 1,C.hat last (2*(t.val+1)))

private theorem score_char (r : Code) (s : Fin 15) : Terminal.phase r s=
    hatCharacter (Triangle.decode r (pointOfNat (s.val+1))) :=
  (by decide +kernel : ∀ r s,Terminal.phase r s=hatCharacter (Triangle.decode r (pointOfNat (s.val+1)))) r s

private theorem character_eq (r v : Code) : character r v=hatCharacter (Triangle.decode r (pointOfNat v.val)) :=
  (by decide +kernel : ∀ r v,character r v=hatCharacter (Triangle.decode r (pointOfNat v.val))) r v

private theorem score_pairs (k : Books.Kind) (x : ℕ → Bool) (r : Code) : Books.score k x r=
    ∑ t : Fin 7, Books.pairWeight k t * ∑ b : Bool,
      (indicator (x (bookEnd k t b).1)-indicator (x (bookEnd k t b).2))*character r (dir t b) := by
  unfold Books.score
  rw [←pairEquiv.sum_comp,Fintype.sum_option,Fintype.sum_prod_type]
  simp only [pairEquiv,Equiv.coe_fn_mk,unpair,show Books.weight k 5=0 by rfl,zero_mul,zero_add,add_zero]
  apply Finset.sum_congr rfl
  intro t _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro b _
  obtain ⟨ends,w,code⟩ := pair_data k t b
  rw [ends,w,score_char,code,character_eq]

/-- The offset in the transported frequency is precisely the original
chart offset expressed in the new four-bit coordinates. -/
def chartOffset (c : GraphRelabel.Change) (L : Four ≃ₗ[Bit] Four) : Books.Signs.Label :=
  (linear c.offset).comp (c.basis.symm.toLinearMap.comp L.symm.toLinearMap)

noncomputable def rawFrequency (c : GraphRelabel.Change) (L : Four ≃ₗ[Bit] Four) (r : Code) : Code :=
  Books.Signs.normalized c L (chartOffset c L) r

theorem raw_frequency_at (c : GraphRelabel.Change) (L : Four ≃ₗ[Bit] Four) (r : Code) (v : Four) :
    Triangle.decode (rawFrequency c L r) (L (c.basis v))=Triangle.decode r v := by
  simp only [rawFrequency,Books.Signs.normalized,Triangle.decode_label,Books.Signs.read_at,
    Triangle.undoLabel,chartOffset,LinearMap.comp_apply,LinearMap.add_apply,LinearEquiv.coe_coe,
    LinearEquiv.symm_apply_apply]
  exact (by decide : ∀ a b : Bit,a+b+b=a) _ _

/-- A placement matches by comparing seven weights, fourteen directed
edges, and their fourteen four-bit directions. No score or product
inequality is part of this data. -/
structure ChartMatch {m : ℕ} (k : Books.Kind) (c : GraphRelabel.Change) (L : Four ≃ₗ[Bit] Four)
    (sites : Sites k → Fin m) (C : Chart) (last : ℕ) (hats : Fin (last+1) ↪ Fin m) where
  pairs : Fin 7 ≃ Fin 7
  weights : ∀ t,Books.pairWeight k (pairs t)=C.weight t
  points : ∀ t b,L (c.basis (pointOfNat (dir (pairs t) b).val))=pointOfNat (dir t b).val
  edges : ∀ t b, ((physicalEdge k (pairs t) b).map sites sites) = (C.testEdge last t b).map hats hats

private theorem chartScore (C : Chart) {last : ℕ} (w : Word (last+1)) (r : Code) :
    C.score w r = ∑ t : Fin 7,C.weight t*∑ b : Bool,
      (indicator (w (C.testEdge last t b).1)-indicator (w (C.testEdge last t b).2))*character r (dir t b) := by
  unfold Chart.score
  apply Finset.sum_congr rfl
  intro t _
  rw [Fintype.sum_bool]
  simp only [Chart.testEdge,Bool.false_eq_true,if_true,if_false]
  ring

/-- The normalized diagram gives the rescaled raw price for every
input word and every output label, using the original physical hats. -/
theorem ChartMatch.score {m : ℕ} {k : Books.Kind} {c : GraphRelabel.Change} {L : Four ≃ₗ[Bit] Four}
    {sites : Sites k → Fin m} {C : Chart} {last : ℕ} {hats : Fin (last+1) ↪ Fin m}
    (h : ChartMatch k c L sites C last hats) (w : Word m) (r : Code) :
    42*(CorePrices.corePrice (Books.core k)).readScore (Gauge.ofChange c) sites w r=
      ((CorePrices.corePrice (Books.core k)).m.normalWeight:ℤ)*C.score (fun t => flipped c.reverseAll (w (hats t)))
        (rawFrequency c L ((Gauge.ofChange c).read r)) := by
  let raw := (Gauge.ofChange c).read r
  let x := fun i:ℕ => if h : i<(OldProfile.coreScreen (Books.core k)).size then
    if c.reverseAll then !(w (sites ⟨i,h⟩)) else w (sites ⟨i,h⟩) else false
  have sc := Books.readScore_eq k (Gauge.ofChange c) sites w r
  change 168*_ = 4*_*Books.score k x raw at sc
  have eq : Books.score k x raw = C.score (fun t => flipped c.reverseAll (w (hats t))) (rawFrequency c L raw) := by
    rw [score_pairs,←h.pairs.sum_comp,chartScore]
    apply Finset.sum_congr rfl
    intro t _
    rw [h.weights]
    congr 1
    apply Finset.sum_congr rfl
    intro b _
    have left := congrArg Prod.fst (h.edges t b)
    have right := congrArg Prod.snd (h.edges t b)
    change sites (physicalEdge k (h.pairs t) b).1=hats (C.testEdge last t b).1 at left
    change sites (physicalEdge k (h.pairs t) b).2=hats (C.testEdge last t b).2 at right
    have chars : character raw (dir (h.pairs t) b)=character (rawFrequency c L raw) (dir t b) := by
      rw [character_eq,character_eq,←h.points t b,raw_frequency_at]
    simp only [x,(end_small k (h.pairs t) b).1,(end_small k (h.pairs t) b).2,dif_pos,chars]
    change (indicator (flipped c.reverseAll (w (sites (physicalEdge k (h.pairs t) b).1)))-
      indicator (flipped c.reverseAll (w (sites (physicalEdge k (h.pairs t) b).2))))*_=_
    rw [left,right]
  rw [eq] at sc
  linarith only [sc]

end Levine.BookPair
