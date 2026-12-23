import Levine.ChartWalshData.SignedPivot4_290Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 290) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000000200000002aa2aaa2aaa2aaaa8, 0x800000000000000000c84cc844c84ccccc, 0x2000000020000626400006664, 0x801000100000000000e070a070e070f0f0, 0xa5a5250, 0x1000100000000000083c283c283c3c3c, 0x8000000000000000008216821682149694, 0x10010001000000000006b00ea002b00ab00, 0x412a402a412a0128, 0x1000100000000000234c024c234c034c, 0x10000000000000000000944086409448964, 0xa700a500a600b70, 0x10000000002000000022058a058a042a158, 0x1000000000000000000423c821c8324813c, 0x2000000026816281669042914]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290


namespace Levine.ChartWalshPrice.SignedPivot4_290

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 290 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 290 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_290
