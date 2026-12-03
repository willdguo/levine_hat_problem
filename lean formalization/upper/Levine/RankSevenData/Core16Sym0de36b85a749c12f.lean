import Levine.RankSevenData.OrbitPlacement
import Levine.RankSevenData.Core16Layouts

namespace Levine.RankSeven.Data.Core16Sym0de36b85a749c12f
open Anchor CutSpace Quotient QuotientBridge QuotientSymmetry SpaceCensus OrbitPrice
set_option maxRecDepth 16384
set_option maxHeartbeats 8000000

private def basisForward : Fin 16 → Fin 16 := ![0,13,14,3,6,11,8,5,10,7,4,9,12,1,2,15]
private def basisInverse : Fin 16 → Fin 16 := ![0,13,14,3,10,7,4,9,6,11,8,5,12,1,2,15]
def basis : Four ≃ₗ[Bit] Four :=
  OrbitPrice.linear basisForward basisInverse (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
private def dualMapForward : Fin 16 → Fin 16 := ![0,1,14,15,11,10,5,4,7,6,9,8,12,13,2,3]
private def dualMapInverse : Fin 16 → Fin 16 := ![0,1,14,15,7,6,9,8,11,10,5,4,12,13,2,3]
def dualMap : Four ≃ₗ[Bit] Four :=
  OrbitPrice.linear dualMapForward dualMapInverse (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
theorem paired : ∀ u v, CutSpace.dot (dualMap u) (basis v) = CutSpace.dot u v := by decide +kernel
theorem forward : ∀ w ∈ Archive.basis 7 16, encoded (action basis (vector w)) ∈ items (Archive.basis 7 16) := by decide +kernel
theorem inverse : ∀ w ∈ Archive.basis 7 16, encoded (action basis.symm (vector w)) ∈ items (Archive.basis 7 16) := by decide +kernel
end Levine.RankSeven.Data.Core16Sym0de36b85a749c12f
