import Levine.LocalDoubleSixImageLiterals
import Levine.ChartWalshData.SignedPivot6_8Parts.Part089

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

theorem inputs_ok :
    LocalDoubleCut.SixFrameProposal.Literals.inputs 8 frames51 entry51 51 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_8.Image051
