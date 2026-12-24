import Levine.ChartWalshData.SignedPivot6_8Literals.Image052.RemainingCheck

namespace Levine.ChartWalshPrice.SignedPivot6_8.Image052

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

theorem head_ok :
    LocalDoubleCut.SixFrameProposal.test rotation6 8 frames52 entry52
      (pool.extend plan 52) guard 52 = true :=
  LocalDoubleCut.SixFrameProposal.Literals.test_of_literals
    (rot:=rotation6) (k:=8) (ts:=frames52) (e:=entry52)
    (w:=pool.extend plan 52) (guard:=guard) (p:=52)
    inputs_ok reject_all_ok price_all_ok literal_ok

end Levine.ChartWalshPrice.SignedPivot6_8.Image052
