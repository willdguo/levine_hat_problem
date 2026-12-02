import Levine.SevenProductLayout

/-! Coordinate frames for two charts with the same physical old plane.
The first frame uses the prescribed basis of its old plane. Pulling its
three generators back through the second chart determines the second frame. -/

namespace Levine.SevenProduct

open Anchor CutSpace QuotientBridge Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

abbrev Slot := Fin 15

def pointCode (v : Four) := encode (linear v)

theorem pointCode_spec : ∀ v : Four, pointOfNat (pointCode v).val=v := by decide

structure Frame where
  old : Fin 3 → Code
  last : Code

def Frame.oldMap (f : Frame) : Three →ₗ[Bit] Four :=
  ∑ i, (LinearMap.proj i : Three →ₗ[Bit] Bit).smulRight (pointOfNat (f.old i).val)

def Frame.map (f : Frame) : Four →ₗ[Bit] Four :=
  f.oldMap.comp (LinearMap.fst Bit Three Bit) +
    (LinearMap.snd Bit Three Bit).smulRight (pointOfNat f.last.val)

theorem Frame.old_apply (f : Frame) (t : Three) : f.map (t,0)=
    ∑ i,t i • pointOfNat (f.old i).val := by simp [Frame.map,Frame.oldMap]

theorem Frame.last_apply (f : Frame) : f.map (0,1)=pointOfNat f.last.val := by simp [Frame.map]

def preferred : Slot → Frame := ![
  ⟨![2,4,8],1⟩, ⟨![1,4,8],2⟩, ⟨![3,4,8],1⟩, ⟨![1,2,8],4⟩, ⟨![2,5,8],1⟩,
  ⟨![1,6,8],2⟩, ⟨![3,5,8],1⟩, ⟨![1,2,4],8⟩, ⟨![2,4,9],1⟩, ⟨![1,4,10],2⟩,
  ⟨![3,4,9],1⟩, ⟨![1,2,12],4⟩, ⟨![2,5,9],1⟩, ⟨![1,6,10],2⟩, ⟨![3,5,9],1⟩]

theorem preferred_onto : ∀ k : Slot, Function.Surjective (preferred k).map := by decide

private theorem preferred_coordinate : ∀ (k : Slot) (v : Four),
    dot (pointOfNat (k.val+1)) ((preferred k).map v) = v.2 := by decide

theorem physical_coordinate (c : GraphRelabel.Change) (v : Four) :
    dot (pointOfNat ((Triangle.oldSlot c).val+1)) v = (c.basis v).2 := by
  have e := DFunLike.congr_fun (Triangle.decode_label
    ((LinearMap.snd Bit Three Bit).comp c.basis.toLinearMap)) v
  change Triangle.decode (Triangle.oldNormal c) v = (c.basis v).2 at e
  rw [← Triangle.oldSlot_normal] at e
  exact e

noncomputable def firstFrame (c : GraphRelabel.Change) := preferred (Triangle.oldSlot c)

noncomputable def secondFrame (a b : GraphRelabel.Change) : Frame where
  old i := pointCode (b.basis.symm (a.basis (pointOfNat ((firstFrame a).old i).val)))
  last := (firstFrame b).last

theorem first_coordinate (c : GraphRelabel.Change) (x : Four) :
    (c.basis ((firstFrame c).map x)).2=x.2 := by
  rw [← physical_coordinate]
  exact preferred_coordinate _ _

theorem common_embedding (a b : GraphRelabel.Change) (t : Three) :
    a.basis ((firstFrame a).map (t,0))=b.basis ((secondFrame a b).map (t,0)) := by
  simp only [Frame.old_apply,secondFrame,pointCode_spec,_root_.map_sum,_root_.map_smul,
    LinearEquiv.apply_symm_apply]

private theorem twoBit : ∀ b : Bit, b=0 ∨ b=1 := by decide

theorem second_onto (a b : GraphRelabel.Change) : Function.Surjective (secondFrame a b).map := by
  let A := (a.basis.toLinearMap).comp (firstFrame a).map
  let B := (b.basis.toLinearMap).comp (secondFrame a b).map
  have old (v : Four) (h : v.2=0) : ∃ u : Four, B u=v := by
    obtain ⟨u,hu⟩ := (preferred_onto (Triangle.oldSlot a)) (a.basis.symm v)
    have hu' : A u=v := by simp [A,firstFrame,hu]
    have hz : u.2=0 := (first_coordinate a u).symm.trans ((congrArg Prod.snd hu').trans h)
    have rep : u=(u.1,0) := Prod.ext rfl hz
    refine ⟨u,?_⟩
    rw [rep] at hu' ⊢
    exact (common_embedding a b u.1).symm.trans hu'
  have last : (B (0,1)).2=1 := by
    have hb := first_coordinate b (0,1)
    simpa only [B,LinearMap.comp_apply,LinearEquiv.coe_coe,Frame.last_apply,secondFrame] using hb
  intro v
  let t := b.basis v
  rcases twoBit t.2 with zero | one
  · obtain ⟨u,hu⟩ := old t zero
    exact ⟨u,b.basis.injective hu⟩
  · have zero' : (t-B (0,1)).2=0 := by simp [one,last]
    obtain ⟨u,hu⟩ := old (t-B (0,1)) zero'
    refine ⟨u+(0,1),b.basis.injective ?_⟩
    change B (u+(0,1))=t
    simp only [map_add,hu,sub_add_cancel]

def oldProject : Four →ₗ[Bit] Four :=
  (LinearMap.inl Bit Three Bit).comp (LinearMap.fst Bit Three Bit)

def shift (a b : GraphRelabel.Change) (f h : Frame) : Product.Label :=
  ((linear a.offset).comp f.map+(linear b.offset).comp h.map).comp oldProject

/-- The chart table inverts the reading of its four generators. The
extra linear form accounts for the signed relabeling on the old plane. -/
def Reads (v : Gauge) (f : Frame) (h : Product.Label) : Prop :=
  ∀ r : Code, (Triangle.decode (v.read r)).comp f.map=Triangle.decode r+h

private theorem xor_cancel (a b : Product.Label) : a+b+b=a := by
  apply LinearMap.ext
  intro v
  exact (by decide : ∀ x y : Bit,x+y+y=x) _ _

theorem reads_cover (a b : GraphRelabel.Change) (f h : Frame)
    (old : ∀ t : Three,a.basis (f.map (t,0))=b.basis (h.map (t,0)))
    (zero : ∀ t : Three,(a.basis (f.map (t,0))).2=0)
    (ontoF : Function.Surjective f.map) (ontoH : Function.Surjective h.map)
    (P Q : Gauge) (hP : Reads P f 0) (hQ : Reads Q h (shift a b f h)) :
    ∀ i : State, ∃ j : State,
      (Gauge.ofChange a).read (first i)=P.read (first j) ∧
      (Gauge.ofChange b).read (second i)=Q.read (second j) := by
  intro i
  let left := (Triangle.decode (first i)).comp a.basis.toLinearMap + linear a.offset
  let right := (Triangle.decode (second i)).comp b.basis.toLinearMap + linear b.offset
  let φ := shift a b f h
  have comp : Product.Compatible (Triangle.decode (first i)) (Triangle.decode (second i)) :=
    (by decide : ∀ i : State, ∀ t : Three, Triangle.decode (first i) (t,0)=
      Triangle.decode (second i) (t,0)) i
  have rel : Product.Compatible (left.comp f.map) (right.comp h.map+φ) := by
    intro t
    let v := a.basis (f.map (t,0))
    have hv : v=(v.1,0) := Prod.ext rfl (zero t)
    have same : Triangle.decode (first i) v=Triangle.decode (second i) v := by
      conv_lhs => rw [hv]
      exact (comp v.1).trans (congrArg (Triangle.decode (second i)) hv.symm)
    simp only [left,right,φ,shift,oldProject,LinearMap.comp_apply,LinearMap.add_apply,
      LinearEquiv.coe_coe,LinearMap.fst_apply,LinearMap.inl_apply,← old]
    change Triangle.decode (first i) v+_ = Triangle.decode (second i) v+_+(_+_)
    rw [same]
    exact (by decide : ∀ a b c : Bit,a+b=a+c+(b+c)) _ _ _
  obtain ⟨j,h1,h2⟩ := states_complete _ _ rel
  have pre (c : Gauge) (d : GraphRelabel.Change) (i j : Code) (g : Frame)
      (onto : Function.Surjective g.map)
      (eq : ((Triangle.decode i).comp d.basis.toLinearMap + linear d.offset).comp g.map =
        (Triangle.decode (c.read j)).comp g.map) :
      (Gauge.ofChange d).read i=c.read j := by
    apply Triangle.decode_injective
    rw [show (Gauge.ofChange d).read i=SevenPhysical.label _ from encode_eq _,Triangle.decode_label]
    apply LinearMap.ext
    intro x
    obtain ⟨z,rfl⟩ := onto x
    exact DFunLike.congr_fun eq z
  refine ⟨j,pre P a _ _ f ontoF ?_,pre Q b _ _ h ontoH ?_⟩
  · rw [hP,add_zero,h1]
  · rw [hQ,h2]
    exact (xor_cancel (right.comp h.map) φ).symm

end Levine.SevenProduct
