import Levine.ChartWalshData.Parallel6_60Parts.Lower
import Levine.ChartWalshData.Parallel6_60Parts.Price0Complete
import Levine.ChartWalshData.Parallel6_60Parts.Price1Complete

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_plan : valid 6 60 plan = true := valid_of_shapes lower_ok shape0 shape1
end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
