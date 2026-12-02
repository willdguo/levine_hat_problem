import Levine.BookOrbitMoves

/-! An invertible change of the three pair coordinates is specified by
the images of the three binary coordinate vectors. This gives an exact
finite representation for the rotations used in the book catalogue. -/

namespace Levine.BookPair

open Anchor
open scoped Classical

structure RotationCode where
  a : Fin 8
  b : Fin 8
  c : Fin 8
  deriving DecidableEq, Repr

namespace RotationCode

private abbrev point := AnchorPrice.threeEquiv

private def addBits (x y : Fin 8) := Fin.ofNat 8 (x.val ^^^ y.val)

private theorem add_points : ∀ x y : Fin 8,point (addBits x y)=point x+point y := by
  decide +kernel

private theorem pick (x : Fin 8) (b : Bool) :
    point (if b then x else 0)=(if b then (1 : Bit) else 0) • point x := by
  cases b <;> simp [show point 0=0 by decide]

def act (R : RotationCode) (x : Fin 8) : Fin 8 :=
  addBits (addBits (if x.val.testBit 0 then R.a else 0) (if x.val.testBit 1 then R.b else 0))
    (if x.val.testBit 2 then R.c else 0)

def linear (R : RotationCode) : Three →ₗ[Bit] Three :=
  (LinearMap.proj 0).smulRight (point R.a)+(LinearMap.proj 1).smulRight (point R.b)+
    (LinearMap.proj 2).smulRight (point R.c)

theorem read (R : RotationCode) (x : Fin 8) : point (R.act x)=R.linear (point x) := by
  rw [act,add_points,add_points,pick,pick,pick]
  rfl

def Valid (R : RotationCode) : Prop := Function.Injective R.act
instance (R : RotationCode) : Decidable R.Valid := inferInstanceAs (Decidable (Function.Injective R.act))

noncomputable def equiv (R : RotationCode) (h : R.Valid) : Three ≃ₗ[Bit] Three :=
  LinearEquiv.ofBijective R.linear (Finite.injective_iff_bijective.mp (by
    intro x y eq
    obtain ⟨i,rfl⟩ := point.surjective x
    obtain ⟨j,rfl⟩ := point.surjective y
    exact congrArg point (h (point.injective ((R.read i).trans (eq.trans (R.read j).symm))))))

private theorem decompose : ∀ x : Three,
    (x 0) • point 1+(x 1) • point 2+(x 2) • point 4=x := by decide +kernel

def ofEquiv (U : Three ≃ₗ[Bit] Three) : RotationCode :=
  ⟨point.symm (U (point 1)),point.symm (U (point 2)),point.symm (U (point 4))⟩

theorem ofEquiv_apply (U : Three ≃ₗ[Bit] Three) (x : Three) : (ofEquiv U).linear x=U x := by
  change (x 0) • point (point.symm _)+(x 1) • point (point.symm _)+(x 2) • point (point.symm _)=_
  simpa only [Equiv.apply_symm_apply,map_add,map_smul] using (congrArg U (decompose x))

theorem ofEquiv_valid (U : Three ≃ₗ[Bit] Three) : (ofEquiv U).Valid := by
  intro i j eq
  have h := congrArg point eq
  rw [read,read,ofEquiv_apply,ofEquiv_apply] at h
  exact point.injective (U.injective h)

theorem ofEquiv_equiv (U : Three ≃ₗ[Bit] Three) : (ofEquiv U).equiv (ofEquiv_valid U)=U := by
  ext x i
  exact congrFun (ofEquiv_apply U x) i

def pair (R : RotationCode) (t : Fin 7) : Fin 7 := Fin.ofNat 7 ((R.act ⟨t.val+1,by omega⟩).val-1)

theorem pair_eq (R : RotationCode) (h : R.Valid) (t : Fin 7) : R.pair t=rotateIndex (R.equiv h) t := by
  let u := rotateIndex (R.equiv h) t
  have eq := index_value (R.equiv h) t
  change point ⟨u.val+1,by omega⟩=R.linear (point ⟨t.val+1,by omega⟩) at eq
  rw [←read] at eq
  change Fin.ofNat 7 ((R.act ⟨t.val+1,by omega⟩).val-1)=u
  rw [←point.injective eq]
  exact Fin.ext (by simp)

end RotationCode
end Levine.BookPair
