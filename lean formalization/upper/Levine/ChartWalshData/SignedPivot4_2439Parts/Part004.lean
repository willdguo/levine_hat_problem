import Levine.ChartWalshData.SignedPivot4_2439Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2439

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

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8000000000008000000800000aaaa8282828282aaa282, 0x8000000000008000000800000c8c8c0c0c4c440c8c0c0, 0x24240000000000000000000000000000000000004242000000006242, 0x303000000000000000000010000000000000e0e0d0d0c0c0c0e0e0c0, 0x2424000000000000000000000000000000004a4a0000424200004242, 0x28081010040400082000, 0x14140000000000000000001000000000000082820000000002828282, 0x3c0000000000000000000000000000000000e300d300c7004300c300, 0x28140000000800000000000800000000000000004182418241aa4182, 0xc3000000008000000000008000000000000000013c003c403c003c0, 0x18240000000000000000000000000000000081628142814281428142, 0xc300000000000000000001000000080000003c003d007c0036003c0, 0x182400000000000000000000000000000000a14281428142014a8142, 0x3c0000000000000000000000000000000000c3204310c304c308c300, 0x28140000000000000000001000000080000061824182408241020182]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2439 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2439 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439


namespace Levine.ChartWalshPrice.SignedPivot4_2439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2439
