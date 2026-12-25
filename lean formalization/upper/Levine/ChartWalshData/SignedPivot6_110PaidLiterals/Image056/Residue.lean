import Levine.ChartWalshPackedImageSmallResidual
import Levine.ChartWalshData.SignedPivot6_110PaidLiterals.Image056.Entry

namespace Levine.ChartWalshPrice.SignedPivot6_110.Image056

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
def residualAddresses : List (Code 18) := [⟨38291, by decide⟩, ⟨49353, by decide⟩, ⟨51337, by decide⟩, ⟨114886, by decide⟩, ⟨164269, by decide⟩]
theorem residual_ok :
    scan (fun j => force (Sparse.Basic.reduced 6 entry.scheme (fromNat 18 j))
      (guard (entry.address j))) 18 0 (Star.Literals.packedResidual residualAddresses) = true := by
  kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_110.Image056
