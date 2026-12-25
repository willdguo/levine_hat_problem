import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Join
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_0
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_1
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_2
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_3
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_4
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_5
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_6
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check1_7

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open ChartWalsh.Lanes
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem row59Part1Cached : RotatedCache.resultCached 6 scheme59 row59Cache1 &&& row59Holes = row59Holes := by
  rewrite [row59HolesPieces]
  exact (row59_join1 _ _ _ (row59_join1 _ _ _ (row59_join1 _ _ _ row59Check1_0 row59Check1_1) (row59_join1 _ _ _ row59Check1_2 row59Check1_3)) (row59_join1 _ _ _ (row59_join1 _ _ _ row59Check1_4 row59Check1_5) (row59_join1 _ _ _ row59Check1_6 row59Check1_7)))
theorem row59Part1 : result rotation6 scheme59 price1 &&& row59Holes = row59Holes := by
  simpa only [row59Cache1_ok, RotatedCache.result_eq] using row59Part1Cached

end Levine.ChartWalshPrice.Pivot6_230.Parts
