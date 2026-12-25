import Levine.ChartWalshPackedImageSingleton

/-! A few unpaid addresses: checked price masks are contiguous; the original
packed scanner only sees the corresponding single markers. -/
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
open private marker_at_single from Levine.ChartWalshPackedImageSingleton
open LocalDoubleCut.SixFrameProposal.Literals (priceReady)

variable {d : ℕ}

def compactResidual : List (Code d) → ℕ
  | [] => 0
  | a :: xs => 2^a.val ||| compactResidual xs

def packedResidual : List (Code d) → ℕ
  | [] => 0
  | a :: xs => 2^(32*a.val+31) ||| packedResidual xs

private theorem shift_read (a j : ℕ) :
    (2^(32*a+31) : ℕ).testBit (32*j+31) = (2^a : ℕ).testBit j := by
  by_cases h : j = a
  · subst j
    simp [Nat.testBit_two_pow]
  · have h' : 32*j+31 ≠ 32*a+31 := by omega
    simp [Nat.testBit_two_pow,h,Ne.symm h,h',Ne.symm h']

private theorem packed_read (xs : List (Code d)) (j : ℕ) :
    (packedResidual xs).testBit (32*j+31) = (compactResidual xs).testBit j := by
  induction xs with
  | nil => simp [packedResidual,compactResidual]
  | cons a xs ih =>
    simp only [packedResidual,compactResidual,Nat.testBit_or,shift_read,ih]

private theorem packed_outside (xs : List (Code d)) (b : ℕ)
    (miss : (tile 5 SevenProduct.Packed.marker d).testBit b = false) :
    (packedResidual xs).testBit b = false := by
  induction xs with
  | nil => simp [packedResidual]
  | cons a xs ih =>
    have neq : b ≠ 32*a.val+31 := by
      intro h
      rw [h,marker_at_single] at miss
      contradiction
    simp [packedResidual,Nat.testBit_or,Nat.testBit_two_pow,neq,Ne.symm neq,ih]

theorem basic_of_small_residual {rot : List (Move (6+4))} {w : Plan} {e : Entry d}
    {guard : ℕ → ℕ → Bool} {g : Guide} {p : FourSubspaces.Index}
    {paid : ℕ} {xs : List (Code d)}
    (sv : e.scheme.valid 6 p = true)
    (hp : priceReady rot e w e.indices paid = true)
    (all : paid = full d ^^^ compactResidual xs)
    (check : scan (fun j => force (Basic.reduced 6 e.scheme (fromNat d j))
      (guard (e.address j))) d 0 (packedResidual xs) = true) :
    Basic.test rot w guard g (fun _ => some e) p = true := by
  simp only [Basic.test,sv,Bool.true_and]
  let allBits := tile 5 SevenProduct.Packed.marker d
  let u := Bundle.union rot e.scheme (e.indices.filterMap (fun i => w.prices[i]?))
  change scan _ d 0 (allBits ^^^ (u &&& allBits)) = true
  have value : gather d u = paid := beq_iff_eq.mp hp
  have readBit (j : Code d) :
      u.testBit (32*j.val+31) = (full d ^^^ compactResidual xs).testBit j.val := by
    rw [← gather_bit, value, all]
  have eqMask : allBits ^^^ (u &&& allBits) = packedResidual xs := by
    apply Nat.eq_of_testBit_eq
    intro b
    rw [Nat.testBit_xor,Nat.testBit_and]
    cases mark : allBits.testBit b with
    | false => simp [mark,packed_outside xs b mark]
    | true =>
      obtain ⟨j,lt,eq⟩ := tile_only d _ mark
      let x : Code d := ⟨j,lt⟩
      have hit : u.testBit b = (full d ^^^ compactResidual xs).testBit j := by
        rw [eq]
        exact readBit x
      have res : (packedResidual xs).testBit b = (compactResidual xs).testBit j := by
        rw [eq,packed_read]
      have fullj : (full d).testBit j = true := bit_full x
      rw [hit,res,Nat.testBit_xor,fullj]
      cases (compactResidual xs).testBit j <;> decide
  rw [eqMask]
  exact check

theorem of_small_residual {rot : List (Move (6+4))} {w : Plan} {pool : Pool}
    {guard : ℕ → ℕ → Bool} {g : Guide} {bank : Bank} {p : FourSubspaces.Index}
    {e : Entry d} {paid : ℕ} {xs : List (Code d)}
    (entry : bank p = ⟨d,some e⟩)
    (sv : e.scheme.valid 6 p = true)
    (hp : priceReady rot e (pool.extend w p) e.indices paid = true)
    (all : paid = full d ^^^ compactResidual xs)
    (check : scan (fun j => force (Basic.reduced 6 e.scheme (fromNat d j))
      (guard (e.address j))) d 0 (packedResidual xs) = true) :
    Star.test rot w pool guard g bank p = true := by
  unfold Star.test
  rw [entry]
  exact basic_of_small_residual sv hp all check

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star.Literals
