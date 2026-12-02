import Levine.LowUnsignedTransport
import Levine.LowUnsignedShapeMachine
import Levine.CensusOrientationInterface

/-! The numerical incidence checks identify the two distinct endpoint
hats of every edge. The physical orientation is recovered only after
the four-dimensional coordinate change has been made. -/
namespace Levine.LowUnsigned

open Anchor CutSpace GraphRankOne QuotientBridge QuotientSymmetry Terminal
open LowSigned (Layout)

theorem record_ends (z : ℕ) (stars : List ℕ) (u : Fin 15) :
    GraphRecord.ends z stars (u.val+1) = if CensusOrientation.representative z u then
      (pairIndices stars u).reverse else pairIndices stars u := by
  rfl

structure ShapeFacts (L : Layout) (stars : List ℕ) : Prop where
  length : stars.length=L.count
  endpoints (u) : pairIndices stars u=[(L.hat L.first u).val,(L.hat L.second u).val]
  distinct (u) : L.hat L.first u ≠ L.hat L.second u
  first (u) : (stars[(L.hat L.first u).val]?.getD 0).testBit u.val=true
  second (u) : (stars[(L.hat L.second u).val]?.getD 0).testBit u.val=true

theorem facts_of_check {L : Layout} {stars : List ℕ} (ok : shapeOK L stars=true) :
    ShapeFacts L stars := by
  obtain ⟨length,all⟩ := Bool.and_eq_true_iff.mp ok
  have one (u : Fin 15) := List.all_eq_true.mp all u (List.mem_finRange u)
  simp only [Bool.and_eq_true_iff,beq_iff_eq,bne_iff_ne] at one
  exact ⟨beq_iff_eq.mp length,fun u => (one u).1.1.1,
    fun u e => (one u).1.1.2 (congrArg Fin.val e),fun u => (one u).1.2,fun u => (one u).2⟩

/-- The target signature retains the original physical hats, including
arbitrarily many additional hats. -/
theorem normalize_of_transport {s t : List ℕ} (T : Transport s t)
    (L : Layout) (shape : ShapeFacts L t) {n : ℕ} (i j : Point → Fin n)
    (carried : Carries s i j) :
    ∃ (z : Fin 1024) (c : GraphRelabel.Change),
      (Signature.mk z.val t).Realizes (c.head i j) (c.head j i) := by
  obtain ⟨source,incident⟩ := carried
  let placeHat (a : Fin L.count) := source (T.vertex (Fin.cast shape.length.symm a))
  have inj : Function.Injective placeHat := by
    intro a b h
    exact Fin.ext (congrArg (fun k : Fin t.length => k.val)
      (T.vertex.injective (source.injective h)))
  let I := i ∘ points T.basis
  let J := j ∘ points T.basis
  have next (a : Fin L.count) (u : Fin 15) (h : (t[a.val]?.getD 0).testBit u.val=true) :
      placeHat a=I (numbered u) ∨ placeHat a=J (numbered u) := by
    have av : a.val<t.length := by rw [shape.length]; exact a.isLt
    rw [List.getElem?_eq_getElem av,Option.getD_some] at h
    have hit := incident _ _ (T.incidence (Fin.cast shape.length.symm a) u h)
    simpa only [I,J,placeHat,Function.comp_apply,Equiv.apply_symm_apply] using hit
  let A (u : Fin 15) := placeHat (L.hat L.first u)
  let B (u : Fin 15) := placeHat (L.hat L.second u)
  let o (u : Fin 15) := decide (A u=J (numbered u))
  have pair (u : Fin 15) : [I (numbered u),J (numbered u)]=
      if o u then [B u,A u] else [A u,B u] := by
    have distinct : A u ≠ B u := inj.ne (shape.distinct u)
    rcases next _ u (shape.first u) with ha | ha <;> rcases next _ u (shape.second u) with hb | hb
    · exact False.elim (distinct (ha.trans hb.symm))
    · have no : A u ≠ J (numbered u) := fun h => distinct (h.trans hb.symm)
      have bit : o u=false := by simp [o,no]
      rw [if_neg (show ¬o u=true by simp [bit])]
      exact congrArg₂ (fun a b : Fin n => [a,b]) ha.symm hb.symm
    · have yes : A u = J (numbered u) := ha
      have bit : o u=true := by simp [o,yes]
      rw [if_pos bit]
      exact congrArg₂ (fun a b : Fin n => [a,b]) hb.symm ha.symm
    · exact False.elim (distinct (ha.trans hb.symm))
  obtain ⟨z,offset,reverse,gauge⟩ := CensusOrientation.orientation_cover o
  let c : GraphRelabel.Change := ⟨T.basis,offset,reverse⟩
  let place (k : ℕ) := if bound : k<L.count then placeHat ⟨k,bound⟩ else i (numbered 0)
  have placed (a : Fin L.count) : place a.val=placeHat a := by simp [place,a.isLt]
  refine ⟨z,c,place,?_,?_⟩
  · intro a ha b hb eq
    change a<t.length at ha
    change b<t.length at hb
    rw [shape.length] at ha hb
    rw [show place a=placeHat ⟨a,ha⟩ from placed ⟨a,ha⟩,
      show place b=placeHat ⟨b,hb⟩ from placed ⟨b,hb⟩] at eq
    exact congrArg Fin.val (inj eq)
  · intro u
    change (GraphRecord.ends z.val t (u.val+1)).map place=_
    rw [record_ends,shape.endpoints,gauge]
    let changeBit := member offset (numbered u) != reverse
    change _=[if changeBit then J (numbered u) else I (numbered u),
      if changeBit then I (numbered u) else J (numbered u)]
    have h := pair u
    change List.map place (if o u != changeBit then
      [(L.hat L.first u).val,(L.hat L.second u).val].reverse else
      [(L.hat L.first u).val,(L.hat L.second u).val]) = _
    cases ho : o u <;> cases hc : changeBit <;>
      simp only [ho,Bool.false_eq_true,if_true,if_false,Bool.bne_false,Bool.bne_true,
        Bool.not_false,Bool.not_true,List.reverse_cons,List.reverse_nil,List.nil_append,
        List.cons_append,List.map_cons,List.map_nil,placed] at h ⊢ <;>
      simp only [List.cons.injEq,and_true] at h ⊢ <;>
      first | exact ⟨h.1.symm,h.2.symm⟩ | exact ⟨h.2.symm,h.1.symm⟩

end Levine.LowUnsigned
