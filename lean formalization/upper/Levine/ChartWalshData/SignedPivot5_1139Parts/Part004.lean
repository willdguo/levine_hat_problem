import Levine.ChartWalshData.SignedPivot5_1139Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 5 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x2000000000000000000000002000200000000000000000000000080000200000000288000002080208200022082088, 0x40000000004000480040000080000400800000008000000084008400040080480, 0x200000000000000000000000000000600000000200000006000000600000002000, 0x2000000000000000000000002000200000000000000090000000100000400000000090000000004000200060000000, 0x10000000080000000000000010000000000000000000080008, 0x200000000004000400000000000000000800000000000004000000000000080000, 0x40000000000000000040000100000000000000000000000000200000002000400, 0x1000000000004000400040000000000600004000200000002004000200062002000, 0x2000000000000000000000002001000000000000000000000000000000000004000008000004000008000000000488, 0x1040000000000000080000000080000200800000288000002000208200000002080, 0x0, 0x2000000000000000000000002001000000000004000490000000100000000004000010000004100200000000000400, 0x1000000000000000010040000080000000004000010000000180008000020000008, 0x80000400800000010000000184008400042000000, 0x1040000000000000000000000100000400000000090000000100000600000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 1139 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 1139 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139
