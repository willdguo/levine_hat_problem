import Levine.ChartWalshData.Pivot6_230Parts.Price0Head
import Levine.ChartWalshData.Pivot6_230Parts.Price0Bits0
import Levine.ChartWalshData.Pivot6_230Parts.Price0Bits4
import Levine.ChartWalshData.Pivot6_230Parts.Price0Bits8
import Levine.ChartWalshData.Pivot6_230Parts.Price0Bits12

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape0 : shape 6 (fastColumn 6 230) price0 = true :=
  shape_of_parts price0 head0 (join (join bits0_0 bits0_4) (join bits0_8 bits0_12))
end Levine.ChartWalshPrice.Pivot6_230.Parts
