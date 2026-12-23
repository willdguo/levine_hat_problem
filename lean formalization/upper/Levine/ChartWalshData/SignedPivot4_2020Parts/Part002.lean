import Levine.ChartWalshData.SignedPivot4_2020Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2020) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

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

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20002aa02a888aaaa2800, 0x400000000000004000000040088448880888c0844, 0x40000000000000400000200002246000000002044, 0x1000000000000050a09020a00050, 0x1000000000000000000000000000000001000000000020000021800000050, 0x10000000000000000000100000000000000000000040000000000000c0004, 0x10000000000000000000000000010028002820014, 0x4002a00a400aa000800, 0x1000000000000000000000000000000000000000000000002040800280100, 0x1000000000000000000010000000000001000000000002244004420080144, 0x10000000000001000000000020846004488060844, 0x1000000000000000000000004000000040002100e4000300050, 0x100000000000000000000000400000200008050a448a01a2150, 0x100000000040000000000000000000000008214821482100114, 0x100000000040000000000000000000200020014081420142000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020


namespace Levine.ChartWalshPrice.SignedPivot4_2020

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2020 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2020 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2020
