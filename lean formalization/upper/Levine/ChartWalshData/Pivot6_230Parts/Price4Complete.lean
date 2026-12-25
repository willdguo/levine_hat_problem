import Levine.ChartWalshData.Pivot6_230Parts.Price4Head
import Levine.ChartWalshData.Pivot6_230Parts.Price4Bits0
import Levine.ChartWalshData.Pivot6_230Parts.Price4Bits4
import Levine.ChartWalshData.Pivot6_230Parts.Price4Bits8
import Levine.ChartWalshData.Pivot6_230Parts.Price4Bits12

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape4 : shape 6 (fastColumn 6 230) price4 = true :=
  shape_of_parts price4 head4 (join (join bits4_0 bits4_4) (join bits4_8 bits4_12))
end Levine.ChartWalshPrice.Pivot6_230.Parts
