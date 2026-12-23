import Levine.ChartWalshData.SignedPivot4_2296Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2296) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2296


namespace Levine.ChartWalshPrice.SignedPivot4_2296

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

end Levine.ChartWalshPrice.SignedPivot4_2296


namespace Levine.ChartWalshPrice.SignedPivot4_2296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200802882280228820, 0x4000000000000000000000000000400000400000004004c00cc004c00cc00, 0x1000000000000000000000000000000400000400000000004402000000004420, 0x1000000000000000000000000000000000000000000000204010c030c0308010, 0x4000000000000000000000000000000000000000000000000001200000010, 0x40000000000000000081004200c100810, 0x400000000000004000000000000028010, 0x1000000000000000000000000000010000000000000004004c00c400cc00cc00, 0x4000000000000000000000000010000000000000000004402442244224420, 0x0, 0x200802800200028820, 0x10000000400000000000c100c300c300c30, 0x10000000400000004000410841284128410, 0x4000000000000000000000000000000000000000000200010c03040108030, 0x1000000000000000000000000000000000000000000000004810481240120810]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2296


namespace Levine.ChartWalshPrice.SignedPivot4_2296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2296 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2296 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2296
