import Levine.ChartWalshData.SignedPivot4_543Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 543) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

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

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000002002000000000008a2a2a282aaaa2a20a, 0x4000400000040c8084c080c88c4804c, 0x10000000000000000000200000000000040420000000400002246, 0x200000000050d020702030a0508010, 0x1000000000000000000020000000000000000000000000252005a, 0x1018000000002024000c, 0x20000000000000000000204000400000010820216001682008016, 0x1000400040000005100020022002200a000, 0x2000000000000000000000000000000000000002200020020000a, 0x10000000000000011c8224422042244204c, 0x10000000000000000000000200000000010420066002400028046, 0x10000000000000000000a700a100ac00250, 0x100000000000000000000040004000000015a005a201880408050, 0x1000020000000004008023c023c82348214, 0x20000000000000000000000000000000041922816281628920014]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543


namespace Levine.ChartWalshPrice.SignedPivot4_543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 543 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 543 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_543
