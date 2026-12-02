import Levine.SevenProductPhase

/-! The simultaneous coordinate change on the common five-bit state
carries every product character to a fixed signed permutation of the eight
old slots. This retains the orientation information needed by a product price. -/

namespace Levine.SevenProduct

open Anchor CutSpace
open scoped BigOperators Classical

def Aligned (a b : GraphRelabel.Change) (P Q : Gauge) : Prop :=
  ∃ σ : Square ≃ Square, ∃ sign : Square → ℤ,
    (∀ u,|sign u|=1) ∧ ∀ i : State, ∃ j : State,
      (Gauge.ofChange a).read (first i)=P.read (first j) ∧
      (Gauge.ofChange b).read (second i)=Q.read (second j) ∧
      ∀ u, phase u j = sign u * phase (σ u) i

theorem Aligned.cover {a b : GraphRelabel.Change} {P Q : Gauge} (h : Aligned a b P Q) :
    ∀ i : State, ∃ j : State, (Gauge.ofChange a).read (first i)=P.read (first j) ∧
      (Gauge.ofChange b).read (second i)=Q.read (second j) := by
  obtain ⟨_,_,_,H⟩ := h
  intro i
  obtain ⟨j,hp,hq,_⟩ := H i
  exact ⟨j,hp,hq⟩

private theorem read_form (c : GraphRelabel.Change) (i : Code) :
    Triangle.decode ((Gauge.ofChange c).read i) =
      (Triangle.decode i).comp c.basis.toLinearMap + linear c.offset := by
  rw [show (Gauge.ofChange c).read i=SevenPhysical.label _ from encode_eq _,Triangle.decode_label]

private theorem cancel_form (p q : Product.Label) : p+q+q=p := by
  apply LinearMap.ext
  intro u
  exact (by decide : ∀ a b : Bit,a+b+b=a) _ _

theorem aligned_of_reads (a b : GraphRelabel.Change) (P Q : Gauge)
    (hP : Reads P (firstFrame a) 0)
    (hQ : Reads Q (secondFrame a b) (shift a b (firstFrame a) (secondFrame a b))) :
    Aligned a b P Q := by
  let f := firstFrame a
  let h := secondFrame a b
  let A := a.basis.toLinearMap.comp f.map
  let B := b.basis.toLinearMap.comp h.map
  let p := (linear a.offset).comp f.map
  let q := (linear b.offset).comp h.map+shift a b f h
  have az (u : Three) : (A (u,0)).2=0 := first_coordinate a (u,0)
  have ay : (A (0,1)).2=1 := first_coordinate a (0,1)
  have bz : (B (0,1)).2=1 := by
    simpa only [B,h,LinearMap.comp_apply,LinearEquiv.coe_coe,Frame.last_apply,secondFrame]
      using first_coordinate b (0,1)
  let e := Equiv.ofBijective (reindex A B)
    (reindex_bijective A B (a.basis.surjective.comp (preferred_onto _)) az)
  let σ := AnchorPrice.threeEquiv.trans (e.trans AnchorPrice.threeEquiv.symm)
  let sign (u : Square) := hatCharacter (p (AnchorPrice.threeEquiv u,1)+q (0,1))
  refine ⟨σ,sign,fun u => (by decide : ∀ x : Bit, |hatCharacter x|=1) _,?_⟩
  intro i
  obtain ⟨j,hi,hj⟩ := reads_cover a b f h (common_embedding _ _) az (preferred_onto _)
    (second_onto _ _) P Q hP hQ i
  refine ⟨j,hi,hj,?_⟩
  let α := Triangle.decode (first i)
  let β := Triangle.decode (second i)
  have lp : Triangle.decode (first j)=α.comp A+p := by
    have z := hP (first j)
    rw [← hi,read_form,add_zero] at z
    exact z.symm
  have rq : Triangle.decode (second j)=β.comp B+q := by
    have z := hQ (second j)
    rw [← hj,read_form] at z
    calc
      _ = (Triangle.decode (second j)+shift a b f h)+shift a b f h :=
        (cancel_form _ _).symm
      _ = _ := by
        rw [← z]
        apply LinearMap.ext
        intro x
        simp [β,B,h,q,LinearMap.add_apply,LinearMap.comp_apply,add_assoc]
  have comp : Product.Compatible α β := (by decide : ∀ i : State, ∀ t : Three,
    Triangle.decode (first i) (t,0)=Triangle.decode (second i) (t,0)) i
  intro u
  rw [phase_eq,phase_eq,lp,rq,sign_transport α β comp A B p q az ay bz]
  simp only [σ,Equiv.trans_apply,Equiv.apply_symm_apply]
  rfl

end Levine.SevenProduct
