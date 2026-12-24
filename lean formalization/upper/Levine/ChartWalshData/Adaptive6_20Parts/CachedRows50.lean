import Levine.ChartWalshData.Adaptive6_20Parts.CachedHelpers

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem cachedRows50 : Holds cachedCoverageBit 50 52 := @tile cachedCoverageBit 50 2 (by kernel_check_true)
end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
