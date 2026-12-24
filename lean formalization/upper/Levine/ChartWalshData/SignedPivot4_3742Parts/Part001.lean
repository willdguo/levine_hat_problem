import Levine.ChartWalshData.SignedPivot4_3742Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3742) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3742


namespace Levine.ChartWalshPrice.SignedPivot4_3742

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

end Levine.ChartWalshPrice.SignedPivot4_3742


namespace Levine.ChartWalshPrice.SignedPivot4_3742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000200000000888a000000008a8aaa82, 0x40000000000000000000000000000000000000088c800000000c4c088c4, 0x10000000000000200000000000000020000000042420000000000004046, 0x80a000000000c050a0c0, 0x100000000000000010000000042080000000000004a48, 0x4000000000000000000000000000000000000000428000000000c1c080c, 0x10000000000000100000000000000010000000084800000000082068084, 0x4100100004004700e300, 0x2000000000000000100000000000010000400008a010a, 0x10000000000000000000000000000000000000003001000000401c0010c, 0x40000000000000200000000000000010000000000001000000408428106, 0xf60001004000d500300, 0x10000000000000002000000000542001004000052a100, 0x100000000000000000000000000000000000000412000100004431cc104, 0x40000000000000100000000000000020000000009020010000400160104]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3742


namespace Levine.ChartWalshPrice.SignedPivot4_3742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3742 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3742 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3742
