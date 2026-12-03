import Levine.PhysicalLayoutSpan

/-! The seven packed coordinates in rank three consist of four uniform
characters and the three quotient generators. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace QuotientBridge PhysicalCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (packed)

abbrev cutMask (stars : List (Code 7)) := PhysicalLayoutSpan.cutMask (by decide : 7 ≤ 11) stars

theorem represents {k n : ℕ} {i j : Point → Fin n} (xs : List (Code 7))
    (word : Code 7 → ℕ) (read : ∀ x, GradientMask.signBits (word x) = packed 3 k (vector x))
    (p : LowStarChart.Pattern i j (xs.map word))
    (rank : Module.finrank Bit (SpaceCensus.decode (SpaceCensus.Archive.basis 3 k)) = 3) :
    Represents 3 k (cutMask xs) i j :=
  PhysicalLayoutSpan.represents (by decide) xs word read p rank

end Levine.RankThreePhysical
