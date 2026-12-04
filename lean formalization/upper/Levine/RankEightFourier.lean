import Levine.CubeFourier
import Levine.RankEightDoubledMean
import Levine.RankEightTetrahedronMean

/-! Fourier bounds for the two possible rank-eight graphs. -/
namespace Levine.RankEight.Fourier

open Anchor Quotient GraphicMinor Finset
open scoped BigOperators Classical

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
