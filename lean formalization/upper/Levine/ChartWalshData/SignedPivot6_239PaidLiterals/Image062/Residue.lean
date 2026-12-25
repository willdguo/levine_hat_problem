import Levine.ChartWalshPackedImageSmallResidual
import Levine.ChartWalshData.SignedPivot6_239PaidLiterals.Image062.Entry

namespace Levine.ChartWalshPrice.SignedPivot6_239.Image062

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
def residualAddresses : List (Code 18) := [⟨169239, by decide⟩, ⟨173335, by decide⟩, ⟨177367, by decide⟩, ⟨193751, by decide⟩, ⟨230615, by decide⟩, ⟨246999, by decide⟩, ⟨251159, by decide⟩, ⟨255255, by decide⟩]
theorem residual_ok :
    scan (fun j => force (Sparse.Basic.reduced 6 entry.scheme (fromNat 18 j))
      (guard (entry.address j))) 18 0 (Star.Literals.packedResidual residualAddresses) = true := by
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_239.Image062
