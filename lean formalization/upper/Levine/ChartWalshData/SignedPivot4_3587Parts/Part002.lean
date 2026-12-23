import Levine.ChartWalshData.SignedPivot4_3587Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 3587) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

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

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000200000000000000a8a20008002000000000a822a82a, 0x40000000000000000cc800008040000000000cc40cc08, 0x6422000000000000000000006422, 0xf0b01000002000000000e070e030, 0x400000000000000005812000000000000000000004812, 0x20002000000000000002c30000000000000000004302c30, 0x100004000000000084128412, 0x2000200000000000000ce001000040000000400ec00cd00, 0x4004422452a, 0x1280000000000000000401000008, 0x400000000000000009822100000200000000489620922, 0x400000000000000000eb000000000001004000c300d30, 0x84120008040000100400a4528512, 0xc2300008002000100004c1304130, 0x20002000000000000004892000000000010000449124910]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3587 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3587 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587
