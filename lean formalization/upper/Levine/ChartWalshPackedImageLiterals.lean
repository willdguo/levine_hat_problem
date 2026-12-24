import Levine.LocalDoubleSixImageLiterals
import Levine.ChartWalshStarSearch

/-! The original packed test is recovered from independently checked
contiguous payment masks and a final small contiguous scan. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star.Literals
open LocalDoubleCut.Grid PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalsh ChartWalsh.Lanes
open Sparse
open GraphicMinor.Codes (Code fromNat)

open private full bit_full from Levine.LocalDoubleFullMasks
open private force from Levine.ChartWalshSparse
open LocalDoubleCut.Full (gather gather_bit)

open private scan from Levine.LocalDoubleGridTest

variable {d : ℕ}

/-- Every nonzero bit of a packed marker table is a marker in range. -/
private def markerOnly (d z : ℕ) : Prop :=
  ∀ b, z.testBit b = true → ∃ j < 2^d, b = 32*j+31

private theorem tile_only (d : ℕ) :
    markerOnly d (tile 5 SevenProduct.Packed.marker d) := by
  induction d with
  | zero =>
    intro b hb
    change (2^31 : ℕ).testBit b = true at hb
    simp only [Nat.testBit_two_pow,decide_eq_true_eq] at hb
    exact ⟨0,by decide,by omega⟩
  | succ d ih =>
    intro b hb
    simp only [tile,Nat.testBit_or,Nat.testBit_mod_two_pow,Nat.testBit_shiftLeft,
      Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq] at hb
    rcases hb with ⟨_,h⟩|⟨le,h⟩
    · obtain ⟨j,lt,eq⟩ := ih _ h
      exact ⟨j,by rw [pow_succ];omega,eq⟩
    · obtain ⟨j,lt,eq⟩ := ih _ h
      have w : 2^(5+d) = 32*2^d := by rw [pow_add];rfl
      refine ⟨2^d+j,by rw [pow_succ];omega,?_⟩
      rw [w] at le eq
      omega

open LocalDoubleCut.SixFrameProposal.Literals (priceMask priceReady)

theorem basic_of_all_paid {rot : List (Move (6+4))} {w : Plan} {e : Entry d}
    {guard : ℕ → ℕ → Bool} {g : Guide} {p : FourSubspaces.Index} {paid : ℕ}
    (sv : e.scheme.valid 6 p = true)
    (hp : priceReady rot e w e.indices paid = true)
    (all : paid = full d) :
    Basic.test rot w guard g (fun _ => some e) p = true := by
  simp only [Basic.test,sv,Bool.true_and]
  let allBits := tile 5 SevenProduct.Packed.marker d
  let u := Bundle.union rot e.scheme (e.indices.filterMap (fun i => w.prices[i]?))
  change scan _ d 0 (allBits ^^^ (u &&& allBits)) = true
  have value : gather d u = full d := (beq_iff_eq.mp hp).trans all
  have zero : allBits ^^^ (u &&& allBits) = 0 := by
    apply Nat.eq_of_testBit_eq
    intro b
    rw [Nat.zero_testBit,Nat.testBit_xor,Nat.testBit_and]
    cases mark : allBits.testBit b with
    | false => simp [mark]
    | true =>
      obtain ⟨j,lt,eq⟩ := tile_only d _ mark
      let a : Code d := ⟨j,lt⟩
      have hit : u.testBit (32*a.val+31) = true := by
        rw [←gather_bit,value,bit_full]
      change u.testBit (32*j+31) = true at hit
      rw [eq,hit]
      rfl
  rw [zero]
  cases d <;> simp [scan]

theorem of_all_paid {rot : List (Move (6+4))} {w : Plan} {pool : Pool}
    {guard : ℕ → ℕ → Bool} {g : Guide} {bank : Bank} {p : FourSubspaces.Index}
    {e : Entry d} {paid : ℕ}
    (entry : bank p = ⟨d,some e⟩)
    (sv : e.scheme.valid 6 p = true)
    (hp : priceReady rot e (pool.extend w p) e.indices paid = true)
    (all : paid = full d) :
    Star.test rot w pool guard g bank p = true := by
  unfold Star.test
  rw [entry]
  exact basic_of_all_paid sv hp all

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star.Literals
