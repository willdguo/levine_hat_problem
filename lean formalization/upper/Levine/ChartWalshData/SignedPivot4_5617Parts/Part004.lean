import Levine.ChartWalshData.SignedPivot4_5617Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5617 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5617 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x200020000000220aa00000000000000000000020000000000aaaaaa22, 0x40000000000400000000448c00000000000000000040000000000000c8cc8c44, 0x200000010010064260000000000000000000002000000000000002666, 0x4000000000000010000030a000000000000000000040000000000000f0702070, 0x2000400000100100a0000000000000000000002000000000000000850, 0x200000000342c0000000000000000000000000000000038142c34, 0x200000000000214860000000000000000000002000000000082160414, 0x100000000000000000000000000000000000000fa00af00, 0x20000000000050000000000000000000001000000000000800402, 0x40000000244210000000000000000000000000000000032c42304, 0x4000000000000010000044080000000000000000004001000000000088668802, 0x100002100d000000000000000000000000000000000a500f70, 0x40000000000400000000102000000000000000000040010000000000a05a8050, 0x200000100000000000000000000000000000000000000c23c8334, 0x4210000000000000000000001000000000028140810]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 5617 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5617 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617
