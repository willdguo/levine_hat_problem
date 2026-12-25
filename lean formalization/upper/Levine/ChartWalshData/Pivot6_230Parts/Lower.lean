import Levine.ChartWalshData.Pivot6_230Parts.Helpers

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open private lookupCost from Levine.RankFiveMass
theorem lower_ok : decide (216 ≤ lookupCost (Archive.basis 6 230) 0) = true := by kernel_check_true
end Levine.ChartWalshPrice.Pivot6_230.Parts
