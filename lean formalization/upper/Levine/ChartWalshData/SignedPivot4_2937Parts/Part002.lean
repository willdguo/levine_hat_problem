import Levine.ChartWalshData.SignedPivot4_2937Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2937

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2937) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2937


namespace Levine.ChartWalshPrice.SignedPivot4_2937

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

end Levine.ChartWalshPrice.SignedPivot4_2937


namespace Levine.ChartWalshPrice.SignedPivot4_2937

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2880000882088020800, 0x40000000000000040000000000000000c800008800c8004800, 0x40001000000000040000000000000002000000002000004000, 0x40001000100000000000000000000010400000002040100010, 0x40000000100000000000000000000000000000000000004810, 0x40000000000000000000000000000100810, 0x40000000000000010000000000000020010, 0x100000000000000000000000000000011000000000040008000, 0x100001000000000000000000000000000000000002040024002, 0x0, 0x11400000002000008002, 0x3800000081008000000, 0x480000801080108002, 0x1000010001000000000000000000000020800008030c000c010, 0x100000000100000000000000000000001800000081048124012]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2937


namespace Levine.ChartWalshPrice.SignedPivot4_2937

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2937 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2937 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2937
