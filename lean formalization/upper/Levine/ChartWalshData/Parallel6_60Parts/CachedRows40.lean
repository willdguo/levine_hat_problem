import Levine.ChartWalshData.Parallel6_60Parts.CachedHelpers

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem cachedRows40 : Holds cachedCoverageBit 40 44 := @tile cachedCoverageBit 40 4 (by kernel_check_true)
end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
