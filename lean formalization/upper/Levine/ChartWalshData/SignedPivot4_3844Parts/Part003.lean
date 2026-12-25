import Levine.ChartWalshData.SignedPivot4_3844Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3844 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3844 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000200000000000000000000020000000000000000aaaaaaaa, 0xcccccccc, 0x10000000000001000000000000000000002000000000000000000006666, 0x10001000000000100010000000000000000000f0f0f0e0, 0x200000000000000100000000000010000000000000000000000005a5a, 0x2000001000000001000100000000000000000001c3c3c2c, 0x10000000000000000010000000000010000000000000000000082829696, 0x100000000000200000000000000100010000000000010000400df00ef00, 0x10000000000001000040001aa41aa, 0x200000000001000000000000010001000000000001000000433cc23cc, 0x10000000000001000000489628966, 0x1000000000000000010000000000000000000000000001004000ff00ff0, 0x10001000000000000000020000000000100400814aa14a, 0x2000000000000000100000000000000000000000000100004c33c433c, 0x20000010000000000000002000000000010000429826986]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3844 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3844 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844
