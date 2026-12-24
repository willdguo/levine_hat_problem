import Levine.ChartWalshData.SignedPivot4_4171Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4171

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

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000082a2a02000200000088a0aa2a20aa, 0x40000000000040000000000000000000084c4c0000000400008c84c0488080, 0x1000000000000040000000000000000000000000020000000000002400000022, 0x4000000000000000001000702010000000000000b0d060a020, 0x4000000000000000000000584800000200000008100000000a, 0x100000000000000000000000000000000000382c1000000400000c3428100030, 0x40000000020000000000000000000010001606000000000000000092128012, 0x100000000000010000000000000000001000660000000200000084007300c300, 0x400000000201000000000000000000000000001000000000000000010241a0, 0x8423402388, 0x10000066100000040000800419220100, 0x4000000000000000000000000000000000086002000200000005800b5003b0, 0x10000000000000000000000000000000000824020000000000008110211a8110, 0x10000000000000000000008422402000000000081144338c308, 0x20100000000000000000000006804000000040000019021126080]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4171 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4171 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171


namespace Levine.ChartWalshPrice.SignedPivot4_4171

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4171
