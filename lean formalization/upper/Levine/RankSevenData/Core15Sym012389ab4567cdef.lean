import Levine.RankSevenData.OrbitPlacement
import Levine.RankSevenData.Core15Layouts

namespace Levine.RankSeven.Data.Core15Sym012389ab4567cdef
open Anchor CutSpace Quotient QuotientBridge QuotientSymmetry SpaceCensus OrbitPrice
set_option maxRecDepth 16384
set_option maxHeartbeats 8000000

private def basisForward : Fin 16 → Fin 16 := ![0,1,2,3,8,9,10,11,4,5,6,7,12,13,14,15]
private def basisInverse : Fin 16 → Fin 16 := ![0,1,2,3,8,9,10,11,4,5,6,7,12,13,14,15]
def basis : Four ≃ₗ[Bit] Four :=
  OrbitPrice.linear basisForward basisInverse (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
private def dualMapForward : Fin 16 → Fin 16 := ![0,1,2,3,8,9,10,11,4,5,6,7,12,13,14,15]
private def dualMapInverse : Fin 16 → Fin 16 := ![0,1,2,3,8,9,10,11,4,5,6,7,12,13,14,15]
def dualMap : Four ≃ₗ[Bit] Four :=
  OrbitPrice.linear dualMapForward dualMapInverse (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
theorem paired : ∀ u v, CutSpace.dot (dualMap u) (basis v) = CutSpace.dot u v := by decide +kernel
theorem forward : ∀ w ∈ Archive.basis 7 15, encoded (action basis (vector w)) ∈ items (Archive.basis 7 15) := by decide +kernel
theorem inverse : ∀ w ∈ Archive.basis 7 15, encoded (action basis.symm (vector w)) ∈ items (Archive.basis 7 15) := by decide +kernel
end Levine.RankSeven.Data.Core15Sym012389ab4567cdef
