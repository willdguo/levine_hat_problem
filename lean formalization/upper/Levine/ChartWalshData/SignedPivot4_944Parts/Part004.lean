import Levine.ChartWalshData.SignedPivot4_944Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_944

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

end Levine.ChartWalshPrice.SignedPivot4_944


namespace Levine.ChartWalshPrice.SignedPivot4_944

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x82aa000000000002000000000000000000080000000800008a8aaa8aaa8a, 0xc4cc00000000000000000000000000000008000000080000cc8c4ccccccc, 0x462600000040000100000000000000000000000000000000460600006446, 0xd0b000000040000000000000000000000000000010000000d09060c020d0, 0x525a0000000000020000000000000000000100000000000000000a0a0a4a, 0x42c00000000000000000000000000000001000000000000181c2c142c1c, 0x100000000000000000000000010000000000086168484, 0xd70000000000000000000000000000000000000010000200c7006f00ef00, 0x55a200000000000100000000000000000001000000000002558a458a458a, 0x1000000000200038c03cc21cc, 0x816600000040000200000000000000000000000010000002990689468946, 0x7e0000000400000000000000000000000000000000002000f900fd00bd0, 0x100000000000000000008000000080002851aa55aa54a, 0xc33400000000000000000000000000000008000000080200c31c43040014, 0x419600000000000200000000000000000000000000000002499269862982]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_944


namespace Levine.ChartWalshPrice.SignedPivot4_944

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 944 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 944 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_944


namespace Levine.ChartWalshPrice.SignedPivot4_944

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_944
