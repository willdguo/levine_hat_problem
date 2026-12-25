import Levine.ChartWalshData.Pivot6_230Parts.Lower
import Levine.ChartWalshData.Pivot6_230Parts.Price0Complete
import Levine.ChartWalshData.Pivot6_230Parts.Price1Complete
import Levine.ChartWalshData.Pivot6_230Parts.Price2Complete
import Levine.ChartWalshData.Pivot6_230Parts.Price3Complete
import Levine.ChartWalshData.Pivot6_230Parts.Price4Complete
import Levine.ChartWalshData.Pivot6_230Parts.Price5Complete

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid : fastValid 6 230 plan = true := valid_of_shapes lower_ok shape0 shape1 shape2 shape3 shape4 shape5
end Levine.ChartWalshPrice.Pivot6_230.Parts
