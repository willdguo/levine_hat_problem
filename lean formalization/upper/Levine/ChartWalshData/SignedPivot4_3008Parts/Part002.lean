import Levine.ChartWalshData.SignedPivot4_3008Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3008

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3008) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3008


namespace Levine.ChartWalshPrice.SignedPivot4_3008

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

end Levine.ChartWalshPrice.SignedPivot4_3008


namespace Levine.ChartWalshPrice.SignedPivot4_3008

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x800000008a0aa0000aa2a8a2aaaaa, 0x400000000800000008c4c800008c8ccc44cccc, 0x40000000000000000000000000062600006666, 0x1000000040000000001000f0d00000b0f0f0f0e070, 0x1000000040000100000000101a000018580000085a, 0x1000100100400000100000000343c000000003c182c3c, 0x100010010040000000000100094960000000082868696, 0x400000000001000e5000000bf005f00e700, 0x40000010000000000000000152a412a0582, 0x40004000010000000000000000138c13480384, 0x40004000000000100081620000992608460902, 0x1000100000000000000000000053000000ff00ff00d50, 0x1000100000000000800000008254a0000a55a204aa142, 0x1000100000000800000008411c00000214431c4214, 0x100010000000000000000021060000081669824082]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3008


namespace Levine.ChartWalshPrice.SignedPivot4_3008

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3008 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3008 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3008
