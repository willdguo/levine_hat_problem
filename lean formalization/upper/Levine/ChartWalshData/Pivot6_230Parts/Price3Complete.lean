import Levine.ChartWalshData.Pivot6_230Parts.Price3Head
import Levine.ChartWalshData.Pivot6_230Parts.Price3Bits0
import Levine.ChartWalshData.Pivot6_230Parts.Price3Bits4
import Levine.ChartWalshData.Pivot6_230Parts.Price3Bits8
import Levine.ChartWalshData.Pivot6_230Parts.Price3Bits12

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape3 : shape 6 (fastColumn 6 230) price3 = true :=
  shape_of_parts price3 head3 (join (join bits3_0 bits3_4) (join bits3_8 bits3_12))
end Levine.ChartWalshPrice.Pivot6_230.Parts
