import Levine.ChartWalshData.SignedPivot4_2501Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2501) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2501


namespace Levine.ChartWalshPrice.SignedPivot4_2501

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

end Levine.ChartWalshPrice.SignedPivot4_2501


namespace Levine.ChartWalshPrice.SignedPivot4_2501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000000000000000000800008802882288228822, 0x40040000000000000000004000000000000080000cc00cc00cc00cc00, 0x100000200000000000000000100000000000000004402000000004422, 0x40000000000000000000000000000010000000c0304030c030c030, 0x200000000000000000000000000000000000000481200004812, 0x4000000000000000000000001000000000000000000300c200c100c30, 0x100000200000000000000040000000000100000000000000084028412, 0x4000000000010000000cc00c4004e00c400, 0x100000000000000000100000000000000004402442244224402, 0x100000000000000000000000000000000000000000000000002000000, 0x400400100000000000000000000000000100000008802800208220022, 0x100000000000000000c300c300e300c30, 0x400100000000000000040000000000000800008412841284128412, 0x10000000000000000000000000000000000080000c030c030c230c030, 0x400000100000000000000000000000000000000004812481248124812]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2501


namespace Levine.ChartWalshPrice.SignedPivot4_2501

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2501 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2501 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2501
