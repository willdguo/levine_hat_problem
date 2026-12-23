import Levine.ChartWalshData.SignedPivot4_2886Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2886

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

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa8a0000000000000000000020000000800200000aaaa2a2aa2a8, 0x40000000004ccc0000000000000000000004000008040000008c8c4808cccc, 0x100000000006064000000000000000000020000000000000000262600006666, 0x4000000000e0f000000000000000001000000010000020000090306030e0e0, 0x10000000000485800000000000000000000000000000000000018120000484a, 0x10000400000000000000000008382c3c, 0x484000000000000000000000000100004000000000002028494, 0x100000000000000000000000000000010000400100004000000bf007b006b00, 0x4000000000a845000000000000000000000000000000000000148a512a0128, 0xcc31000000000000000010000000000000000000338c330823cc, 0x6099000000000000000000000000100000200000982619220966, 0xa00d0000000000000000000004000000000000000e300b300cd0, 0x8a5000000000000000000020000000804000000a512210aa51a, 0x10000000000000000000000000000000000000000080020000082344338c108, 0x40000000008461000000000000000000020000000000000000211669026980]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2886 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2886 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886
