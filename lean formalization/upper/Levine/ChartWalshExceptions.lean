import Levine.ChartWalshCombined
import Levine.ChartWalshMasks
import Levine.LocalDoubleGridTest

/-! A price need not succeed on every lift. For a missed entry, recover
the cut space by intersecting the kernels of the lifted equations. This
lets a second checker inspect only the entries that still need a proof. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle

open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open PhysicalCutMasks PhysicalCutMasks.Exterior LocalDoubleCut.Grid
open GraphicMinor.Codes (Code vector fromNat)
open ChartWalsh ChartWalsh.Lanes SevenProduct.Packed
open private labels force force_eq from Levine.ChartWalshSparse
open private in_labels zeroSet zero_read from Levine.ChartWalshPivotMinor
open private intersection_read from Levine.ChartWalshMasks
open private scan scan_sound from Levine.LocalDoubleGridTest
open private used from Levine.ChartWalshCombined
open scoped Classical BigOperators

variable {r d : ℕ}

def equations (r : ℕ) (sc : Scheme d) (i : Code d) : List (Cells r) :=
  sc.routes.map fun q => cell (labelSum sc.basis q.blocks) (combine r i q.blocks)

def maskAt (r : ℕ) (sc : Scheme d) (i : Code d) :=
  intersectWords r zeroSet (equations r sc i)

variable {T : Submodule Bit (Cube (r+4))} {p : FourSubspaces.Index}

theorem maskAt_iff (patterns : Patterns r)
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (image : PhysicalFourierBounds.Image T p)
    {sc : Scheme d} (valid : sc.valid r p = true)
    (i : Code d) (hi : Models T sc.basis i.val) (x : Cells r) :
    (maskAt r sc i).testBit x.val = true ↔ vector x ∈ T := by
  have order := beq_iff_eq.mp (Bool.and_eq_true_iff.mp valid).2
  have eqn (z : orthogonal T) : ∃ a ∈ equations r sc i, vector a = z.val := by
    have member : syndrome (r:=r) z.val ∈ labels p := by
      rw [in_labels, ← image]
      exact Finset.mem_image.mpr ⟨z, Finset.mem_univ _, rfl⟩
    rw [← order] at member
    obtain ⟨q,hq,h⟩ := List.mem_map.mp member
    refine ⟨_, List.mem_map.mpr ⟨q,hq,rfl⟩, ?_⟩
    have same : (⟨_,computed_normal T hi q.blocks⟩ : orthogonal T) = z :=
      syndrome_injective T cover ((cell_low _ _).trans h)
    exact congrArg Subtype.val same
  have reads (a : Cells r) : (zeroSet (r:=r) a).testBit x.val = true ↔
      pairing (vector a) (vector x) = 0 := by
    have h := zero_read patterns a (vector x)
    rw [← word_val, GraphicMinor.Codes.word_vector] at h
    rw [h, decide_eq_true_eq]
  rw [maskAt, intersection_read, ← RankSeven.Sections.double_orthogonal T, mem_orthogonal]
  have comm (a b : Cube (r+4)) : pairing a b = pairing b a := by
    simp [pairing, Quotient.dot, mul_comm]
  constructor
  · intro h z hz
    obtain ⟨a,ha,eq⟩ := eqn ⟨z,hz⟩
    change vector a = z at eq
    rw [comm, ← eq]
    exact (reads a).mp (h a ha)
  · intro h a ha
    obtain ⟨q,_,rfl⟩ := List.mem_map.mp ha
    rw [reads,comm]
    exact h _ (computed_normal T hi q.blocks)

namespace Sparse

def inspect (r : ℕ) (sc : Scheme d) (guard : ℕ → ℕ → Bool) (address : ℕ → ℕ)
    (j : ℕ) := force (maskAt r sc (fromNat d j)) (guard (address j))

def verify (rot : List (Move (r+4))) (sc : Scheme d) (cs : List Certificate)
    (guard : ℕ → ℕ → Bool) (address : ℕ → ℕ) (p : FourSubspaces.Index) :=
  let allBits := tile 5 marker d
  sc.valid r p && scan (inspect r sc guard address) d 0
    (allBits ^^^ (union rot sc cs &&& allBits))

theorem dichotomy {rot : List (Move (r+4))} (ok : Rotates rot)
    (patterns : Patterns r) (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (image : PhysicalFourierBounds.Image T p)
    (sc : Scheme d) (cs : List Certificate) (guard : ℕ → ℕ → Bool) (address : ℕ → ℕ)
    (yes : verify rot sc cs guard address p = true) :
    (∃ c ∈ cs, 0 ≤ ∑ x : T, profit c (encode x.val)) ∨
      ∃ a b, (∀ x : Cells r, b.testBit x.val = true ↔ vector x ∈ T) ∧ guard a b = true := by
  obtain ⟨valid,verified⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨i,hi⟩ := index_of_valid image valid
  cases hit : (union rot sc cs).testBit (32*i.val+31) with
  | true =>
    obtain ⟨c,hc,bit⟩ := used rot sc cs _ hit
    exact Or.inl ⟨c,hc,nonnegative ok cover image valid i hi c bit⟩
  | false =>
    refine Or.inr ⟨address i.val, maskAt r sc i, maskAt_iff patterns cover image valid i hi, ?_⟩
    have high : (tile 5 marker d).testBit (32*i.val+31) = true := by
      have mark := congrArg (fun x : ℕ => x.testBit 31) (tile_digit d marker _ i.isLt (by decide))
      simpa only [digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and] using mark
    have e : fromNat d i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
    have good := scan_sound _ _ _ _ verified i.val i.isLt (by
      rw [Nat.testBit_xor, Nat.testBit_and, hit, high]; rfl)
    simpa only [Nat.zero_add, inspect, force_eq, e] using good

end Sparse
end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
