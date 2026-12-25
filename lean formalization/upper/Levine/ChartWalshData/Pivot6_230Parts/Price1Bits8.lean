import Levine.ChartWalshData.Pivot6_230Parts.Helpers

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem bits1_8 : Holds (priceBit price1) 8 12 := @tile (priceBit price1) 8 4 (by kernel_check_true)
end Levine.ChartWalshPrice.Pivot6_230.Parts
