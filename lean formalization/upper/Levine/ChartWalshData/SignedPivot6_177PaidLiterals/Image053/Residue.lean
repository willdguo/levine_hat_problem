import Levine.ChartWalshPackedImageSmallResidual
import Levine.ChartWalshData.SignedPivot6_177PaidLiterals.Image053.Entry

namespace Levine.ChartWalshPrice.SignedPivot6_177.Image053

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open private scan from Levine.LocalDoubleGridTest
open private force from Levine.ChartWalshSparse
open GraphicMinor.Codes (Code fromNat)
def residualAddresses : List (Code 18) := [⟨61822, by decide⟩, ⟨103349, by decide⟩, ⟨114933, by decide⟩, ⟨212142, by decide⟩, ⟨257195, by decide⟩]
theorem residual_ok :
    scan (fun j => force (Sparse.Basic.reduced 6 entry.scheme (fromNat 18 j))
      (guard (entry.address j))) 18 0 (Star.Literals.packedResidual residualAddresses) = true := by
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_177.Image053
