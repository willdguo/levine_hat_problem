import Levine.PhysicalCutMasks
import Levine.RankSevenSpectrum
import Levine.WeightedCuts

/-! Pricing a membership mask averages over the actual physical cut
space. Every cut has the same number of preimages in the ambient hat
cube. The resulting inequality therefore applies to a selector which
receives the entire ambient word. -/
namespace Levine.PhysicalCutMasks

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankSeven.Ambient
open scoped BigOperators

abbrev Members (r m : ℕ) := {x : GraphicMinor.Codes.Code (r+4) // m.testBit x.val=true}

private noncomputable def memberEquiv {r k m n : ℕ} {i j : Point → Fin n}
    (h : Represents r k m i j) : Members r m ≃ physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j)) where
  toFun x := ⟨GraphicMinor.Codes.vector x.val, (h x.val).mp x.property⟩
  invFun y := ⟨GraphicMinor.Codes.word y.val, (h _).mpr (by rw [GraphicMinor.Codes.vector_word]; exact y.property)⟩
  left_inv x := Subtype.ext (GraphicMinor.Codes.word_vector x.val)
  right_inv y := Subtype.ext (GraphicMinor.Codes.vector_word y.val)

noncomputable def cuts {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    Members r m ≃ LinearMap.range (cutMap i j) :=
  (memberEquiv h).trans (RankSeven.Spectrum.charts i j image rank).toEquiv

private theorem sum_eq {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (g : (Point → Bit) → ℤ) :
    (∑ x : Members r m, g (packed r k (GraphicMinor.Codes.vector x.val)))  = QuotientBridge.rangeSum (cutMap i j) g := by
  classical
  let S := LinearMap.range (cutMap i j)
  have align (a b : Fintype S) :
      (∑ c∈@Finset.univ S a,g c.val)=(∑ c∈@Finset.univ S b,g c.val) := by
    cases Subsingleton.elim a b
    rfl
  exact (Equiv.sum_comp (cuts h image rank) (fun c => g c.val)).trans (align _ _)

theorem required {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (w : Point → ℕ) (positive : ∃ t,0<w t) (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    16*(Fintype.card (Members r m):ℤ)*(∑ t,(w t:ℤ)) <
      5*∑ x : Members r m, WeightedCuts.unsigned w (bits (packed r k (GraphicMinor.Codes.vector x.val))) := by
  have large := WeightedCuts.unsigned_screen w positive i j f high
  rw [←sum_eq h image rank,←Nat.card_congr (cuts h image rank),Nat.card_eq_fintype_card] at large
  exact large

end Levine.PhysicalCutMasks
