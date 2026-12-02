import Levine.RankEightCoordinates
import Levine.Quotient.CensusCode

/-! Sum the coefficients by their syndromes. On the annihilator
both the syndrome and the exterior word have to be injective. -/

namespace Levine.RankEight.Doubled

open Quotient SpaceCensus Finset
open scoped BigOperators Classical

private theorem code_add (u v : Q) :
    encode (u+v)=encode u ^^^ encode v := by
  have h : encoded (u+v)=wordXor (encoded u) (encoded v) := by
    apply wordEquiv.injective
    change vector (encoded (u+v)) = vector (wordXor (encoded u) (encoded v))
    rw [vector_xor,vector_encoded,vector_encoded,vector_encoded]
  exact congrArg Fin.val h

def restriction (z : Q) : Fin 8 := ⟨syndrome .doubled (encode z),syndrome_lt .doubled _⟩
def outside (z : Q) : ℕ := exterior .doubled (encode z)

theorem restriction_add (x y : Q) :
    restriction (x+y)=Fin.ofNat 8 ((restriction x).val ^^^ (restriction y).val) := by
  apply Fin.ext
  change syndrome .doubled (encode (x+y)) = _ % 8
  rw [code_add,syndrome_add]
  exact (Nat.mod_eq_of_lt (Nat.xor_lt_two_pow (n:=3) (restriction x).isLt (restriction y).isLt)).symm

theorem outside_add (x y : Q) : outside (x+y)=outside x ^^^ outside y := by
  rw [outside,code_add,exterior_add]
  rfl

/-- Assign zero to missing fibers. At any occupied fiber injectivity
makes the sum equal to the value of its unique member. -/
noncomputable def fiber {R : Type*} [AddCommMonoid R] (A : Submodule Anchor.Bit Q)
    (f : A → R) (s : Fin 8) : R :=
  ∑ z : A, if restriction z.val=s then f z else 0

theorem fiber_at {R : Type*} [AddCommMonoid R] {A : Submodule Anchor.Bit Q}
    (inj : Function.Injective (fun z : A => restriction z.val)) (f : A → R) (x : A) :
    fiber A f (restriction x.val)=f x := by
  unfold fiber
  have eq (z : A) : restriction z.val=restriction x.val ↔ z=x := inj.eq_iff
  simp [eq]

theorem fiber_missing {R : Type*} [AddCommMonoid R] {A : Submodule Anchor.Bit Q}
    (f : A → R) {s : Fin 8} (none : ¬∃ z : A, restriction z.val=s) : fiber A f s=0 := by
  apply Finset.sum_eq_zero
  intro z _
  exact if_neg (fun h => none ⟨z,h⟩)

theorem sum_fibers {R : Type*} [AddCommMonoid R] (A : Submodule Anchor.Bit Q) (f : A → R) :
    ∑ s, fiber A f s=∑ z, f z := by
  unfold fiber
  rw [Finset.sum_comm]
  simp

end Levine.RankEight.Doubled
