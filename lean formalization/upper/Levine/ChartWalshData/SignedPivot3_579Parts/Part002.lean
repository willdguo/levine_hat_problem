import Levine.ChartWalshData.SignedPivot3_579Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 579) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xa8aa000000008882a0aa20280028, 0x4cc8cc8cccccccc8cccc848cc4884088, 0x18996426000089994466000000006020, 0x70f0f0b0f000e0f090b0f0a050a04080, 0x24a5581aa58500000000580a00004008, 0x3c043c3c1c082c381c380c2c34203008, 0x9496294929690000000094801000, 0x1c00ad0074003800, 0x158a05aa0000000054a85008, 0x4c330000cc02cc3310c83188108800c8, 0x18620000994689628860982690200840, 0x500f0000f00f60020df005a0008008e0, 0x245a0000a00a855a8552a10804002048, 0x3c8200003cc32cc3c13cc128c0204028, 0x28860000280229924996618660804800]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 579 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 579 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579
