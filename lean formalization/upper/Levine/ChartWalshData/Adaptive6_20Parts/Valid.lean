import Levine.ChartWalshData.Adaptive6_20Parts.Lower
import Levine.ChartWalshData.Adaptive6_20Parts.Price0Complete
import Levine.ChartWalshData.Adaptive6_20Parts.Price1Complete
import Levine.ChartWalshData.Adaptive6_20Parts.Price2Complete

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_plan : valid 6 20 plan = true := valid_of_shapes lower_ok shape0 shape1 shape2
end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
