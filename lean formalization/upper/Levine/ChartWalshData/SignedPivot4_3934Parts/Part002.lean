import Levine.ChartWalshData.SignedPivot4_3934Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3934) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3934


namespace Levine.ChartWalshPrice.SignedPivot4_3934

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

end Levine.ChartWalshPrice.SignedPivot4_3934


namespace Levine.ChartWalshPrice.SignedPivot4_3934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20002000000000000000000000000000000000000000000000000aa2aaaaa, 0x4000008000000000000000040000000000000000c84c88cc, 0x100000000000000100020000000000000004000000000000000000002246, 0x1000000000004000008000000000000000000000000000000000e0f0a0f0, 0x100020000000000000000000000000000000000000852, 0x2000200000000000000000000000000000000000000000000000008342814, 0x82928096, 0x100000000000400000000000000000000000000000001000040049002a00, 0x1000000000000000000000000000010000400412a0028, 0x20002000000000000008000000000000000000000000010000004234c224c, 0x20000000000000000000000001000000409660844, 0x80000000000000000000000000001004000af001b0, 0x20002000000000000000200000000000000000000000000100400004a2112, 0x4000000000000000000000040000000000100004403c0114, 0x100000000000000100000000000000000004000000000010000460960192]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3934


namespace Levine.ChartWalshPrice.SignedPivot4_3934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3934 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3934 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3934
