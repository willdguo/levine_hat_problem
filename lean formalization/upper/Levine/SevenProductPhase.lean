import Levine.SevenProductFrames

/-! The product character after a simultaneous chart normalization.
Changing exterior lifts translates the eight slots. The remaining fixed
sign at a slot can be accounted for by reversing its ordered endpoints. -/

namespace Levine.SevenProduct

open Anchor CutSpace
open scoped BigOperators Classical

set_option maxRecDepth 8192

def oldMap (A : Four →ₗ[Bit] Four) : Three →ₗ[Bit] Three :=
  (LinearMap.fst Bit Three Bit).comp (A.comp (LinearMap.inl Bit Three Bit))

def reindex (A B : Four →ₗ[Bit] Four) (u : Three) : Three :=
  oldMap A u+(A (0,1)).1+(B (0,1)).1

theorem reindex_bijective (A B : Four →ₗ[Bit] Four) (onto : Function.Surjective A)
    (first : ∀ u : Three,(A (u,0)).2=0) : Function.Bijective (reindex A B) := by
  have inject := Finite.injective_iff_surjective.mpr onto
  have e : Function.Injective (oldMap A) := by
    intro u v h
    have q : A (u,0)=A (v,0) := Prod.ext h ((first u).trans (first v).symm)
    exact congrArg Prod.fst (inject q)
  apply Finite.injective_iff_bijective.mp
  intro u v h
  exact e (add_right_cancel (add_right_cancel h))

private theorem character_sum : ∀ x y : Bit, hatCharacter (x+y)=hatCharacter x*hatCharacter y := by decide

theorem sign_transport (a b : Product.Label) (comp : Product.Compatible a b)
    (A B : Four →ₗ[Bit] Four) (p q : Product.Label)
    (old : ∀ t : Three,(A (t,0)).2=0) (aLast : (A (0,1)).2=1) (bLast : (B (0,1)).2=1)
    (u : Three) :
    Product.productSign (a.comp A+p) (b.comp B+q) u =
      hatCharacter (p (u,1)+q (0,1))*Product.productSign a b (reindex A B u) := by
  let t := oldMap A u
  let y := (A (0,1)).1
  let z := (B (0,1)).1
  have A0 : A (u,0)=(t,0) := Prod.ext rfl (old u)
  have Ay : A (0,1)=(y,1) := Prod.ext rfl aLast
  have Bz : B (0,1)=(z,1) := Prod.ext rfl bLast
  have Au : A (u,1)=(t+y,1) := by
    rw [show (u,(1:Bit))=(u,0)+(0,1) by simp,map_add,A0,Ay]
    rfl
  have bz : b (z,1)=b (z,0)+b (0,1) := by
    rw [show (z,(1:Bit))=(z,0)+(0,1) by simp,map_add]
  have az : a (t+y+z,1)=a (t+y,1)+a (z,0) := by rw [← map_add]; rfl
  simp only [Product.productSign,LinearMap.add_apply,LinearMap.comp_apply,Au,Bz,bz]
  change hatCharacter _=hatCharacter _*hatCharacter (a (t+y+z,1)+b (0,1))
  rw [az,comp,← character_sum]
  congr 1
  abel

end Levine.SevenProduct
