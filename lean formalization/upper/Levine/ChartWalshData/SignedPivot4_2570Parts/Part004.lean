import Levine.ChartWalshData.SignedPivot4_2570Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2570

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

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000800000002000200008a8a82a2aaaaaaaa, 0xccccccc4c8ccc8cc, 0x10000040000000002000200004242000000006266, 0x1000100010000000d0d0d0e0e0e0e0e0, 0x20000000800010000000000020000520200004a4a, 0x1000100010000000141c0c04083c2c2c, 0x10000040000010000000000020000000082928686, 0x4001000100010000000df00d700eb00e700, 0x1000000000001000000000000558a558a41aa452a, 0x8100010001000000013cc03cc23cc03cc, 0x20000000000010000000000009946896689628164, 0x400000000000000000007d007c00bf00fe0, 0x1000000000000000200020002855a854aa15aa542, 0x80000000000000000c314c32cc32cc12c, 0x20000000000000002000200024116498669824804]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2570 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2570 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570


namespace Levine.ChartWalshPrice.SignedPivot4_2570

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2570
