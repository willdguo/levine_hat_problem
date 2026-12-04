import Levine.CutSpectrum
import Levine.GraphicMinorCodes
import Levine.Quotient.RankOne

/-! Character orthogonality for subspaces of a finite binary cube. -/
namespace Levine.RankEight.Fourier

open Anchor Quotient GraphicMinor Finset
open scoped BigOperators Classical
open private encode_lt from Levine.Quotient.RankOne

theorem word_val {d : ℕ} (x : Cube d) : (Codes.word x).val=encode x :=
  Nat.mod_eq_of_lt (encode_lt x)

theorem encode_add {d : ℕ} (x y : Cube d) : encode (x+y)=encode x ^^^ encode y := by
  simpa only [←word_val] using congrArg Fin.val (Codes.word_add x y)

def pairing {d : ℕ} (z : Cube d) : Module.Dual Bit (Cube d) where
  toFun x := dot z x
  map_add' x y := by simp [dot,mul_add,sum_add_distrib]
  map_smul' k x := by simp [dot,Pi.smul_apply,smul_eq_mul,Finset.mul_sum,mul_left_comm]

theorem pairing_coordinate {d : ℕ} (z : Cube d) (i : Fin d) :
    pairing z (coordinate i)=z i := by
  simp [pairing,dot,coordinate,Pi.single_apply,mul_ite]

private theorem sum_coordinates {d : ℕ} (x : Cube d) : ∑ i,x i • coordinate i = x := by
  funext j
  simp [Finset.sum_apply,coordinate,Pi.single_apply,Pi.smul_apply,smul_eq_mul,mul_ite]

theorem dual_ext {d : ℕ} (l : Module.Dual Bit (Cube d)) (x : Cube d) :
    pairing (fun i => l (coordinate i)) x=l x := by
  calc
    _ = ∑ i,l (x i • coordinate i) := by simp [pairing,dot,smul_eq_mul,mul_comm]
    _ = _ := by rw [←map_sum,sum_coordinates]

noncomputable def dual {d : ℕ} : Cube d ≃ₗ[Bit] Module.Dual Bit (Cube d) where
  toFun := pairing
  invFun := fun l i=>l (coordinate i)
  left_inv z := funext (pairing_coordinate z)
  right_inv l := LinearMap.ext (dual_ext l)
  map_add' x y := by ext z; simp [pairing,dot,add_mul,sum_add_distrib]
  map_smul' k x := by ext z; simp [pairing,dot,Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]

noncomputable def orthogonal {d : ℕ} (S : Submodule Bit (Cube d)) : Submodule Bit (Cube d) :=
  S.dualAnnihilator.comap dual.toLinearMap

theorem mem_orthogonal {d : ℕ} (S : Submodule Bit (Cube d)) (z : Cube d) :
    z∈orthogonal S ↔ ∀ x∈S,pairing z x=0 := S.mem_dualAnnihilator (pairing z)

/-- Mean strictly above six forces a Fourier sum strictly above
six times the size of the packed ambient cube. -/
theorem required {d : ℕ} (S : Submodule Bit (Cube d)) (g : Cube d → ℤ)
    (high : 6*(Fintype.card S : ℤ)<∑ x:S,g x.val) :
    6*((2^d : ℕ) : ℤ)<∑ z:orthogonal S,coefficient g z.val := by
  letI := CutSpectrum.dualFintype (V:=Cube d)
  let e : orthogonal S ≃ S.dualAnnihilator :=
    dual.toEquiv.subtypeEquiv (fun _ => Iff.rfl)
  have h := (CutSpectrum.mean_test S g 6 1).mp (by simpa using high)
  have hs := Equiv.sum_comp e (fun z : S.dualAnnihilator => CutSpectrum.coefficient g z.val)
  have terms (z : orthogonal S) : CutSpectrum.coefficient g (e z).val=coefficient g z.val := rfl
  rw [← hs] at h
  simpa only [terms,one_mul,Fintype.card_fun,Fintype.card_fin,show Fintype.card Bit=2 by decide] using h

end Levine.RankEight.Fourier
