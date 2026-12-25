import Levine.ChartWalshData.Pivot6_230Parts.Row55.Cache1

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open ChartWalsh.Lanes
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem row55Part1Cached : RotatedCache.resultCached 6 scheme55 row55Cache1 &&& row55Holes = row55Holes := by decide +kernel
theorem row55Part1 : result rotation6 scheme55 price1 &&& row55Holes = row55Holes := by
  simpa only [row55Cache1_ok, RotatedCache.result_eq] using row55Part1Cached

end Levine.ChartWalshPrice.Pivot6_230.Parts
