import Levine.ChartWalshData.Pivot6_230Parts.Data

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part24 : Segment testImage 24 28 := @segment _ 24 4 (by kernel_check_true)
end Levine.ChartWalshPrice.Pivot6_230.Parts
