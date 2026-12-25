import Levine.ChartWalshData.Pivot6_230Parts.Price5Head
import Levine.ChartWalshData.Pivot6_230Parts.Price5Bits0
import Levine.ChartWalshData.Pivot6_230Parts.Price5Bits4
import Levine.ChartWalshData.Pivot6_230Parts.Price5Bits8
import Levine.ChartWalshData.Pivot6_230Parts.Price5Bits12

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape5 : shape 6 (fastColumn 6 230) price5 = true :=
  shape_of_parts price5 head5 (join (join bits5_0 bits5_4) (join bits5_8 bits5_12))
end Levine.ChartWalshPrice.Pivot6_230.Parts
