import Levine.RankSevenData.AnchorScore
import Levine.RankSevenData.CoreProfile

/-! A complete frequency list gives the exact chart words on which a
signed cap must be averaged. This uses the ordinary double-annihilator
identity, so the table is averaged with the physical distribution. -/

namespace Levine.RankSeven.AnchorMean

open Anchor CutSpace Quotient QuotientBridge SpaceCensus WeightedCuts RankEight.Fourier FiniteGame
open GradientMask Finset CoreProfile
open scoped BigOperators Classical
open private cut_word from Levine.RankSevenData.CoreProfile

def allowed (frequencies : List Code) (w : Code) :=
  frequencies.all (fun v=> !(BitScores.mask (vector v)).testBit w.val)

theorem allowed_iff (T : Submodule Bit Q) (freqs : List Code)
    (exact_ : ∀ v : Code,v∈freqs ↔ vector v∈orthogonal T) (w : Code) :
    allowed freqs w=true ↔ vector w∈T := by
  have entry (v : Code) : (!(BitScores.mask (vector v)).testBit w.val)=true ↔
      pairing (vector v) (vector w)=0 := by
    have bit:=BitScores.mask_at (vector v) (vector w)
    rw [encoded_vector] at bit
    simp only [bit,Bool.not_eq_true',decide_eq_false_iff_not,not_not]
    rfl
  rw [allowed,List.all_eq_true,←Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff T]
  constructor
  · intro h phi hp
    let y:=dual.symm phi
    have inH : y∈orthogonal T := by
      change (dual y)∈T.dualAnnihilator
      simpa only [y,LinearEquiv.apply_symm_apply] using hp
    have yes : encoded y∈freqs := (exact_ _).mpr (by simpa only [vector_encoded] using inH)
    have zero:=(entry _).mp (h _ yes)
    rw [vector_encoded] at zero
    change dual y (vector w)=0 at zero
    simpa only [y,LinearEquiv.apply_symm_apply] using zero
  · intro h v hv
    exact (entry _).mpr (h (dual (vector v)) ((exact_ v).mp hv))

theorem transfer (T : Submodule Bit Q) (freqs : List Code)
    (exact_ : ∀ v : Code,v∈freqs ↔ vector v∈orthogonal T) (g : Code→ℤ)
    (tested : let W:={v : Code // allowed freqs v=true}
      (∑ w:W,g w.val)≤6*(Fintype.card W:ℤ)) :
    (∑ z:T,g (encoded z.val))≤6*(Fintype.card T:ℤ) := by
  let W:={v : Code // allowed freqs v=true}
  let e : T≃W :=
    { toFun := fun z=>⟨encoded z.val,(allowed_iff T freqs exact_ _).mpr (by simpa only [vector_encoded] using z.property)⟩
      invFun := fun w=>⟨vector w.val,(allowed_iff T freqs exact_ _).mp w.property⟩
      left_inv := fun z=>Subtype.ext (vector_encoded z.val)
      right_inv := fun w=>Subtype.ext (encoded_vector w.val) }
  have sums:=e.sum_comp (fun w:W=>g w.val)
  change (∑ z:T,g (encoded z.val))=(∑ w:W,g w.val) at sums
  rw [sums,Fintype.card_congr e]
  exact tested

/-- The sign comparison may use a global simplex shift and a reversal,
both of which are absorbed by the exterior labels in the local maximum. -/
theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (marked : ℕ) (ref : Code→ℕ) (g : Code→ℤ)
    (fit : ∀ z∈Frozen.physical d k,∀ a b : Fin 16,
      CoreScore.signedTerm (pack (Ambient.packed 7 k.val z)) marked (ref (encoded z)) a b≤g (encoded z))
    (signs : ∀ (x : Word n) (z : Q),Ambient.packed 7 k.val z=cutMap d.first d.second ((physicalWord n).symm x) →
      ∃ shift : Four,∃ rev : Bool,∀ v,active d.first d.second x v=true → cutBits marked v=true →
        x (d.first v)=(cutBits (ref (encoded z)) v ^^ member shift v ^^ rev))
    (small : let T:=Frozen.physical d k
      (∑ z:T,g (encoded z.val))≤6*(Fintype.card T:ℤ)) : VisibleCensus.priceCheck d (fun _=>1) := by
  let U:=Function.invFun (Ambient.packed 7 k.val)
  have back (z : Q) : U (Ambient.packed 7 k.val z)=z :=
    Function.leftInverse_invFun (Ambient.packed_injective (Ambient.seven_rank k)) z
  apply CoreScore.price d k image (fun c=>g (encoded (U c))) _ (by simpa only [back] using small)
  intro x a b
  let c:=cutMap d.first d.second ((physicalWord n).symm x)
  have seen : coordinates c∈decode (Archive.basis 7 k.val) := image ▸ LinearMap.mem_range_self _ _
  obtain ⟨z,hz⟩ := (Ambient.packed_range c).mpr seen
  change _≤8*g (encoded (U c))
  rw [←hz,back]
  have real : cutBits (pack (Ambient.packed 7 k.val z))=active d.first d.second x := by
    rw [cut_word,hz]
    simp only [c,bits_cutMap,Equiv.apply_symm_apply]
  obtain ⟨shift,rev,h⟩:=signs x z hz
  have diag:=CoreScore.switched_bound d x a b shift rev _ marked (ref (encoded z)) real (by simpa only [real] using h)
  exact diag.trans (mul_le_mul_of_nonneg_left (fit z ⟨(physicalWord n).symm x,hz.symm⟩ _ _) (by decide))

end Levine.RankSeven.AnchorMean
