import Levine.LocalDoubleFull

/-! A split form of the four-dimensional image check. Price and minor
tests determine the entire residual mask once. Each child of a scan
checks the corresponding half of that mask in a separate declaration. -/

namespace Levine.LocalDoubleCut.Full

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
open private force from Levine.ChartWalshSparse

variable {d : ℕ}

def part (e : Entry d) (guard : ℕ → ℕ → Bool) (depth x z : ℕ) :=
  scan (fun a => force (Basic.reduced 4 e.scheme (fromNat d a)) (guard (e.address a)))
    depth x z

theorem part_join {e : Entry d} {guard : ℕ → ℕ → Bool} {depth x z : ℕ}
    (left : part e guard depth x (z % 2^(2^depth)) = true)
    (right : part e guard depth (x+2^depth) (z >>> (2^depth)) = true) :
    part e guard (depth+1) x z = true := by
  rw [part,scan,Bool.or_eq_true]
  exact .inr (Bool.and_eq_true_iff.mpr ⟨left,right⟩)

def residual (rot : List (Move (4+4))) (k : ℕ) (t : Table 4 d) (e : Entry d)
    (w : Plan) (p : FourSubspaces.Index) (z : ℕ) :=
  t.valid k e.scheme.basis && e.scheme.valid 4 p && (remaining rot t e w == z)

theorem test_of_parts {rot : List (Move (4+4))} {k : ℕ} {t : Table 4 d} {e : Entry d}
    {w : Plan} {p : FourSubspaces.Index} {z : ℕ} {guard : ℕ → ℕ → Bool}
    (ok : residual rot k t e w p z = true) (parts : part e guard d 0 z = true) :
    test rot k t e w guard p = true := by
  obtain ⟨inputs,rest⟩ := Bool.and_eq_true_iff.mp ok
  rw [test,beq_iff_eq.mp rest]
  exact Bool.and_eq_true_iff.mpr ⟨inputs,parts⟩

end Levine.LocalDoubleCut.Full
