import Levine.ChartWalshData.SignedPivot4_4155Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4155) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4155


namespace Levine.ChartWalshPrice.SignedPivot4_4155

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

end Levine.ChartWalshPrice.SignedPivot4_4155


namespace Levine.ChartWalshPrice.SignedPivot4_4155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000200000000000002000200000000000000000000002000000000aa2aaaaa, 0x40000000000000004000000000000000000000000000000000000cc4ccccc, 0x1000000000000010000000000000000000000000200000000000006666, 0x10000000000000100000000000000000000000002000000000f070b0f0, 0x4000000000000000400000000000000000000000000000000000000001a52, 0x20002000000000000020002000000000000000000000020000000003c1c3c34, 0x86169616, 0x2000200000000000000100000000000000004000000010010000400ff00ff00, 0x4000000000000000000040000000110000400152a55aa, 0x10000000000002000200000000000000040000010010000004334c23cc, 0x4000000000000000000000000000000000400000000011000000499468966, 0x400000000000000000000000000000000000400000001001004000e700fd0, 0x10000000000002000200000000000004000000010000100400a05a815a, 0x4000000000000000004000000000100100004c21cc31c, 0x200020000000000000010000000000000000004000001000010000428164916]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4155


namespace Levine.ChartWalshPrice.SignedPivot4_4155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4155 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4155 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4155
