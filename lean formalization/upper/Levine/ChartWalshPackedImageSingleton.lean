import Levine.ChartWalshPackedImageLiterals

/-! One remaining packed address. All expensive payment checks are supplied by
independent literal leaves; only the original guard at one address is scanned. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star.Literals
open LocalDoubleCut.Grid PhysicalCutMasks PhysicalCutMasks.Exterior
open ChartWalsh ChartWalsh.Lanes
open Sparse
open GraphicMinor.Codes (Code fromNat)
open private full bit_full from Levine.LocalDoubleFullMasks
open private force from Levine.ChartWalshSparse
open LocalDoubleCut.Full (gather gather_bit)
open private scan from Levine.LocalDoubleGridTest
open private tile_only from Levine.ChartWalshPackedImageLiterals
open LocalDoubleCut.SixFrameProposal.Literals (priceReady)

variable {d : ℕ}

private theorem marker_at_single (d : ℕ) (a : Code d) :
    (tile 5 SevenProduct.Packed.marker d).testBit (32*a.val+31) = true := by
  rw [tile_bit _ _ _ _ (by rw [pow_add]; simp only [show (2:ℕ)^5=32 by decide]; have := a.isLt; omega)]
  rw [show (32*a.val+31)%2^5=31 by omega]
  decide

theorem basic_of_singleton {rot : List (Move (6+4))} {w : Plan} {e : Entry d}
    {guard : ℕ → ℕ → Bool} {g : Guide} {p : FourSubspaces.Index}
    {paid : ℕ} {a : Code d}
    (sv : e.scheme.valid 6 p = true)
    (hp : priceReady rot e w e.indices paid = true)
    (all : paid = full d ^^^ 2^a.val)
    (check : scan (fun j => force (Basic.reduced 6 e.scheme (fromNat d j))
      (guard (e.address j))) d 0 (2^(32*a.val+31)) = true) :
    Basic.test rot w guard g (fun _ => some e) p = true := by
  simp only [Basic.test,sv,Bool.true_and]
  let allBits := tile 5 SevenProduct.Packed.marker d
  let u := Bundle.union rot e.scheme (e.indices.filterMap (fun i => w.prices[i]?))
  change scan _ d 0 (allBits ^^^ (u &&& allBits)) = true
  have value : gather d u = paid := beq_iff_eq.mp hp
  have readBit (j : Code d) :
      u.testBit (32*j.val+31) = (full d ^^^ 2^a.val).testBit j.val := by
    rw [← gather_bit, value, all]
  have eqMask : allBits ^^^ (u &&& allBits) = 2^(32*a.val+31) := by
    apply Nat.eq_of_testBit_eq
    intro b
    rw [Nat.testBit_xor,Nat.testBit_and,Nat.testBit_two_pow]
    by_cases same : b = 32*a.val+31
    · subst b
      have hit := readBit a
      rw [Nat.testBit_xor, bit_full, Nat.testBit_two_pow] at hit
      simp at hit
      simp [allBits,marker_at_single,hit]
    · cases mark : allBits.testBit b with
      | false => simp [mark,same,Ne.symm same]
      | true =>
        obtain ⟨j,lt,eq⟩ := tile_only d _ mark
        let x : Code d := ⟨j,lt⟩
        have different : x.val ≠ a.val := by
          intro he
          apply same
          change j = a.val at he
          omega
        have hit := readBit x
        rw [Nat.testBit_xor,bit_full,Nat.testBit_two_pow] at hit
        simp [different,Ne.symm different] at hit
        change u.testBit (32*j+31) = true at hit
        have hit' : u.testBit b = true := by rw [eq]; exact hit
        simp [mark,hit',same,Ne.symm same]
  rw [eqMask]
  exact check

theorem of_singleton {rot : List (Move (6+4))} {w : Plan} {pool : Pool}
    {guard : ℕ → ℕ → Bool} {g : Guide} {bank : Bank} {p : FourSubspaces.Index}
    {e : Entry d} {paid : ℕ} {a : Code d}
    (entry : bank p = ⟨d,some e⟩)
    (sv : e.scheme.valid 6 p = true)
    (hp : priceReady rot e (pool.extend w p) e.indices paid = true)
    (all : paid = full d ^^^ 2^a.val)
    (check : scan (fun j => force (Basic.reduced 6 e.scheme (fromNat d j))
      (guard (e.address j))) d 0 (2^(32*a.val+31)) = true) :
    Star.test rot w pool guard g bank p = true := by
  unfold Star.test
  rw [entry]
  exact basic_of_singleton sv hp all check

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star.Literals
