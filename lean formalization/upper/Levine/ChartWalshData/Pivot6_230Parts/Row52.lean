import Levine.ChartWalshData.Pivot6_230Parts.Data

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part52 : Segment testImage 52 53 := @segment _ 52 1 (by kernel_check_true)
end Levine.ChartWalshPrice.Pivot6_230.Parts
