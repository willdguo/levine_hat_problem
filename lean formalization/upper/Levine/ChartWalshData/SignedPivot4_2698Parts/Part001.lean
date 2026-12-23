import Levine.ChartWalshData.SignedPivot4_2698Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2698) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2698


namespace Levine.ChartWalshPrice.SignedPivot4_2698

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

end Levine.ChartWalshPrice.SignedPivot4_2698


namespace Levine.ChartWalshPrice.SignedPivot4_2698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x80820200000000, 0x808008000000000000000040000000000000080800040400000, 0x8008000000000000000040000000000000000000000000040, 0x40400000, 0x800000000000000000000000000000000000000020200000040, 0x0, 0x0, 0x800000000000000000000000000000000008200820040000000, 0x2000000000000000000000000000000000000002008000000100, 0x2008000000000000000000000000000000000200008001400000, 0x8000000000000000000000000000000008002800201000140, 0x2000000200000000000000000000000000000280028000400100, 0x200000000000000000000000000008002000000000040, 0x8200000000000000040000000000008200000041000100, 0x2800008200000000000000040000000000000082008201000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2698


namespace Levine.ChartWalshPrice.SignedPivot4_2698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2698 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2698 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2698
