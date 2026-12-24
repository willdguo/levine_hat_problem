import Levine.ChartWalshData.Adaptive6_20Parts.CachedHelpers

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem cachedRows28 : Holds cachedCoverageBit 28 30 := @tile cachedCoverageBit 28 2 (by kernel_check_true)
end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
