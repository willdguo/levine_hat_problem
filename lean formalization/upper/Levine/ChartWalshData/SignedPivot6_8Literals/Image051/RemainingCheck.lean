import Levine.ChartWalshData.SignedPivot6_8Literals.Image051.CombinedMasks

namespace Levine.ChartWalshPrice.SignedPivot6_8.Image051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
open private force from Levine.ChartWalshSparse
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 1048576

theorem literal_ok :
    scan (fun a => force (Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Sparse.Basic.reduced 6 entry51.scheme (fromNat 18 a))
      (guard (entry51.address a))) 18 0
      (LocalDoubleCut.SixFrameProposal.Literals.literalRemaining 18 rejectAll paidAll) = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_8.Image051
