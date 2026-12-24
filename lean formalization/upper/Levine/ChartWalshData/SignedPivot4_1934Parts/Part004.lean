import Levine.ChartWalshData.SignedPivot4_1934Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1934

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

end Levine.ChartWalshPrice.SignedPivot4_1934


namespace Levine.ChartWalshPrice.SignedPivot4_1934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x222a020000000000000000000000000000000002000200000000a8828880, 0xc4c000000000c0c00000000000004000000004000000000000088c04c80, 0x240600000000180900000000000000000000000100000000000000000600, 0x30000000000030b0000000000000000000000040000000001000a080d080, 0x25a0000000025a500000000000000000000000100000000000008521a02, 0x3c3c000000003c3c00000000000004000000000000000000100008001810, 0x2000000292900000000000000000000000200020000000080909092, 0x40000000000000000001000e1000100, 0x2a5500000000000000000000010000000000000200020000000041824182, 0x433000000000c0100000000000000000000004000000000100001c00380, 0x240802000000180400000000010000000000000100000000000081028902, 0x300e00000000100d00000000000004000000004000000000000000800700, 0xa2502000000051800000000010000000000000100000000000020528500, 0x1443000000001481000000000000000000000000000000000000c1008110, 0x99400000000010000000000000200020000000041924910]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1934


namespace Levine.ChartWalshPrice.SignedPivot4_1934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1934 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1934 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1934


namespace Levine.ChartWalshPrice.SignedPivot4_1934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1934
