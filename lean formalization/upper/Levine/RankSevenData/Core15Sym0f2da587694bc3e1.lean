import Levine.RankSevenData.OrbitPlacement
import Levine.RankSevenData.Core15Layouts

namespace Levine.RankSeven.Data.Core15Sym0f2da587694bc3e1
open Anchor CutSpace Quotient QuotientBridge QuotientSymmetry SpaceCensus OrbitPrice
set_option maxRecDepth 16384
set_option maxHeartbeats 8000000

private def basisForward : Fin 16 → Fin 16 := ![0,15,2,13,10,5,8,7,6,9,4,11,12,3,14,1]
private def basisInverse : Fin 16 → Fin 16 := ![0,15,2,13,10,5,8,7,6,9,4,11,12,3,14,1]
def basis : Four ≃ₗ[Bit] Four :=
  OrbitPrice.linear basisForward basisInverse (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
private def dualMapForward : Fin 16 → Fin 16 := ![0,1,15,14,9,8,6,7,5,4,10,11,12,13,3,2]
private def dualMapInverse : Fin 16 → Fin 16 := ![0,1,15,14,9,8,6,7,5,4,10,11,12,13,3,2]
def dualMap : Four ≃ₗ[Bit] Four :=
  OrbitPrice.linear dualMapForward dualMapInverse (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)
theorem paired : ∀ u v, CutSpace.dot (dualMap u) (basis v) = CutSpace.dot u v := by decide +kernel
theorem forward : ∀ w ∈ Archive.basis 7 15, encoded (action basis (vector w)) ∈ items (Archive.basis 7 15) := by decide +kernel
theorem inverse : ∀ w ∈ Archive.basis 7 15, encoded (action basis.symm (vector w)) ∈ items (Archive.basis 7 15) := by decide +kernel
end Levine.RankSeven.Data.Core15Sym0f2da587694bc3e1
