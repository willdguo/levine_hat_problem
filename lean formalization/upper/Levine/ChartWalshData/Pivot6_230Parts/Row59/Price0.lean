import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Join
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_0
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_1
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_2
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_3
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_4
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_5
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_6
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Check0_7

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open ChartWalsh.Lanes
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem row59Part0Cached : (RotatedCache.resultCached 6 scheme59 row59Cache0 ||| row59Holes) &&& row59Mask = row59Mask := by
  rewrite [row59HolesPieces, row59MaskPieces]
  exact (row59_join0 _ _ _ _ _ (row59_join0 _ _ _ _ _ (row59_join0 _ _ _ _ _ row59Check0_0 row59Check0_1) (row59_join0 _ _ _ _ _ row59Check0_2 row59Check0_3)) (row59_join0 _ _ _ _ _ (row59_join0 _ _ _ _ _ row59Check0_4 row59Check0_5) (row59_join0 _ _ _ _ _ row59Check0_6 row59Check0_7)))
theorem row59Part0 : (result rotation6 scheme59 price0 ||| row59Holes) &&& row59Mask = row59Mask := by
  simpa only [row59Cache0_ok, RotatedCache.result_eq] using row59Part0Cached

end Levine.ChartWalshPrice.Pivot6_230.Parts
