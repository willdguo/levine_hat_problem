import Levine.ChartWalshData.Adaptive6_20Parts.Helpers

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem bits0_8 : Holds (priceBit price0) 8 12 := @tile (priceBit price0) 8 4 (by kernel_check_true)
end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
