import Levine.CutSpectrum
import Levine.GraphicMinorCodes
import Levine.RankEightDoubledMean
import Levine.RankEightTetrahedronMean

/-! Character orthogonality on the actual packed cut space. The same
coordinate characters occur in the numerical tables and in the
annihilator of an arbitrary binary subspace. -/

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

private theorem incompatible {X : Type*} (g : X→ℤ) (a b : Fintype X) {u v : ℤ}
    (lo : u < ∑ x∈@univ X a,g x) (hi : (∑ x∈@univ X b,g x)≤v) (lt : v≤u) : False := by
  cases Subsingleton.elim a b
  exact (not_lt_of_ge (hi.trans lt)) lo

theorem doubled {S : Submodule Bit (Cube 11)}
    (ri : Function.Injective (fun z : orthogonal S => Doubled.restriction z.val))
    (oi : Function.Injective (fun z : orthogonal S => Doubled.outside z.val)) :
    (∑ x:S,score .doubled (encode x.val)) ≤ 6*(Fintype.card S : ℤ) := by
  by_contra! high
  have needed := required S (fun x => score .doubled (encode x)) high
  have cap := Doubled.fourier_sum (orthogonal S) ri oi
  exact incompatible (fun z : orthogonal S=>coefficient (fun x=>score .doubled (encode x)) z.val)
    _ _ needed cap (by decide)

theorem tetrahedron {S : Submodule Bit (Cube 12)}
    (ri : Function.Injective (fun z : orthogonal S => Tetrahedron.syn (Codes.word z.val)))
    (oi : Function.Injective (fun z : orthogonal S => Tetrahedron.extWord (Codes.word z.val))) :
    (∑ x:S,score .tetrahedron (encode x.val)) ≤ 6*(Fintype.card S : ℤ) := by
  let A := orthogonal S
  let f (z : A) : Tetrahedron.Frequency := Codes.word z.val
  let p := univ.image f
  have finj : Function.Injective f := by
    intro a b eq
    exact Subtype.ext ((Codes.vector_word a.val).symm.trans ((congrArg Codes.vector eq).trans (Codes.vector_word b.val)))
  have hz : f 0=0 := Fin.ext (by simp [f,word_val,encode])
  have inP (x : A) : f x∈p := mem_image_of_mem f (mem_univ x)
  have add (x y : A) : f (x+y)=Tetrahedron.frequencySum (f x) (f y) :=
    Codes.word_add _ _
  have sum := Tetrahedron.fourier_sum p (hz ▸ inP 0) (fun u hu v hv => by
      obtain ⟨x,_,rfl⟩ := mem_image.mp hu
      obtain ⟨y,_,rfl⟩ := mem_image.mp hv
      rw [←add];exact inP _)
    (by intro u hu v hv; obtain ⟨x,_,rfl⟩ := mem_image.mp (show u∈p from hu); obtain ⟨y,_,rfl⟩ := mem_image.mp (show v∈p from hv); exact fun h=>congrArg f (ri h))
    (by intro u hu v hv; obtain ⟨x,_,rfl⟩ := mem_image.mp (show u∈p from hu); obtain ⟨y,_,rfl⟩ := mem_image.mp (show v∈p from hv); exact fun h=>congrArg f (oi h))
  change (∑ z∈univ.image f,Tetrahedron.spectrum z.val)≤24574 at sum
  rw [sum_image (fun _ _ _ _ h=>finj h)] at sum
  simp only [f,word_val,Tetrahedron.spectrum_eq] at sum
  by_contra! high
  have needed := required S (fun x => score .tetrahedron (encode x)) high
  exact incompatible (fun z : orthogonal S=>coefficient (fun x=>score .tetrahedron (encode x)) z.val)
    _ _ needed sum (by decide)

end Levine.RankEight.Fourier
