import Levine.ChartWalshData.SignedPivot4_4443Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4443

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 4443) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4443


namespace Levine.ChartWalshPrice.SignedPivot4_4443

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

end Levine.ChartWalshPrice.SignedPivot4_4443


namespace Levine.ChartWalshPrice.SignedPivot4_4443

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000002000000020000000000000000a2aaaaaaaaaa, 0x40000000000000000000000000000000000000004000000000c4cccccc8ccc, 0x100000200000000000000000002000000020000004000000000666600002666, 0x40000000400000000000000010000000000000000000400000f0f0f070b0f0, 0x100000200040000000000000001000000010000000000400000505a00001a5a, 0x4000000000000001000000000000000000004000034283c1c2c3c, 0x200400000000000000001000000010000000000040000000092168696, 0x100000000000000000000000000000000000000000000000000f700ff00a300, 0x40000100000000000000000002000000010000000000000000000051aa01a0, 0x338c33cc33c4, 0x100000000000000000002000000010000000000000000916699669964, 0x40000000000000001000000000000000400040000005b00f700ff0, 0x100040000000000000001000000020000004000400000a55aa15aa558, 0x100000000040000000000000010000000000000000000040000413cc33c833c, 0x40000100400000000000000001000000020000000000040000619669162994]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4443


namespace Levine.ChartWalshPrice.SignedPivot4_4443

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4443 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4443 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4443
