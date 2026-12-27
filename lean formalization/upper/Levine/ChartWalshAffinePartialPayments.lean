import Levine.ChartWalshOrbitPrices
import Levine.ChartWalshPartialPrices

namespace Levine.GraphCutSpan.Fixed.Symmetry

open Anchor Quotient QuotientBridge RankSeven LocalDoubleCut.Grid
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse PhysicalCutMasks LocalDoubleCut.Full
open GraphicMinor.Codes (Code vector fromNat)
open private direct_nonnegative from Levine.ChartWalshPartialPrices

variable {r k d : ℕ} {sc : Scheme d} {p : FourSubspaces.Index} {w : Plan}

/-- A partial payment already rules out a high strategy at any lift in its
mask. This allows the existing affine orbit closure to transport bulk or tiny
payments alike; no equality between price tables is assumed. -/
theorem seal_partial {rot : List (Move (r+4))} (ok : Rotates rot)
    (patterns : Patterns r) (sv : sc.valid r p = true) (all : readsBasis r sc = true)
    (reject : Star.Rejects r k w p)
    {z : ℕ} (payment : Payments.Paid rot sc w z) : Sealed r k sc z := by
  intro x hit n i j distinct odd chart rank _ m rep eq f high
  have same : m = maskAt r sc x := beq_iff_eq.mp eq
  subst m
  let T := Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨model,image⟩ := model_of_mask_at (T:=T) patterns sv all rep
  have cover := Ambient.covers i j chart rank
  obtain ⟨c,mem,paid⟩ := payment x hit
  exact (reject distinct odd chart high image c mem
    (paid.elim (nonnegative ok cover image sv x model c)
      (direct_nonnegative cover image sv x model c))).elim

end Levine.GraphCutSpan.Fixed.Symmetry
