import Levine.ChartWalshData.Parallel6_60Parts.Helpers

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open private lookupCost from Levine.RankFiveMass
theorem lower_ok : decide (216 ≤ lookupCost (Archive.basis 6 60) 0) = true := by kernel_check_true
end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
