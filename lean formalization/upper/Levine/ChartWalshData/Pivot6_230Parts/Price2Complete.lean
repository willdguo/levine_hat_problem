import Levine.ChartWalshData.Pivot6_230Parts.Price2Head
import Levine.ChartWalshData.Pivot6_230Parts.Price2Bits0
import Levine.ChartWalshData.Pivot6_230Parts.Price2Bits4
import Levine.ChartWalshData.Pivot6_230Parts.Price2Bits8
import Levine.ChartWalshData.Pivot6_230Parts.Price2Bits12

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape2 : shape 6 (fastColumn 6 230) price2 = true :=
  shape_of_parts price2 head2 (join (join bits2_0 bits2_4) (join bits2_8 bits2_12))
end Levine.ChartWalshPrice.Pivot6_230.Parts
