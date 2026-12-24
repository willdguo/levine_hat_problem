import Levine.ChartWalshData.SignedPivot4_903Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_903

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

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xaa2a0000000000000000000000000080000000080000aa8aaa2aaaaa, 0x800000000800008cccc84cc8cc, 0x89190000000000000000000000000000000000000000264600006246, 0x4000000000000000000000000010000000b0d0e070e070, 0xa125000004000000000000000000100000000000000000000a5a4a5a, 0x283c0000040000000000000000001000000000000000381c283c283c, 0x82160000004000000000000000000000000010000000000082168296, 0xeb000100040000000000000000001000000010000200bf00ef00ef00, 0x412a0100004000000000000000000000000000000002158a05aa45aa, 0xc8130001004000000000000000000000000000000200324c23cc23cc, 0x62190001040000000000000000001000000010000002994689648946, 0xe00f00010000000000000000000000800000000002000bd00ff00ff0, 0x4a250001000000000000000000000000000000080002a15aa55aa55a, 0xc33c0100000000000000000000000000000000080200821cc33cc33c, 0x69160100000000000000000000000080000000000002299629966916]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 903 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 903 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_903


namespace Levine.ChartWalshPrice.SignedPivot4_903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_903
