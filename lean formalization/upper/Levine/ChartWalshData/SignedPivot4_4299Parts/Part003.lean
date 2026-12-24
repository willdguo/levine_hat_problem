import Levine.ChartWalshData.SignedPivot4_4299Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4299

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

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000020000000200020000a8228a228882, 0x40000000000040000000000000000000000000000000040000cc80cc48cc0c, 0x1000000000000040000000000000000000020000000200000000642600004026, 0x4000000000000000001000002010000000000060b060702090, 0x40000000000000000000000002000000020000401000000812, 0x1000000000000000000000000000000010000020100000040000202430182c38, 0x40000000020000000000000000000000000002000000000000000016120412, 0x1000000000000100000000000000000010000000100000000000e800fc00ed00, 0x40000000020100000000000000000000000000000000020000000010224528, 0x100000001000000400002184234821c4, 0x892089008844, 0x4000000000000000000000000000000000002000000000000004900b700570, 0x1000000000000000000000000000000000020002000200020000841205100158, 0x100000000000000000000000020000000040000c13040080100, 0x20100000000000000000000020002000200000000411608120180]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4299 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4299 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299
