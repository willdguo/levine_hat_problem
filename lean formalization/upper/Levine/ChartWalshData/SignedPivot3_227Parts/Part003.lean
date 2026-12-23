import Levine.ChartWalshData.SignedPivot3_227Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 3 16 ![0xaaaa0000000000000002aaaaaaaa, 0xcccc0000000000000000cccccccc, 0x6666000000000000000200006666, 0xf0f00000000010001000f0f0f0f0, 0x5a5a00000000000100011a5a5a5a, 0x100010000c3c3c3c, 0x9696000000000001000186969696, 0xbf000000000010001000ff00f700, 0x15aa000000000001000155aa55aa, 0x338c000000001000100023cc0384, 0x1000181668124, 0xfb000000000000000000ff007f0, 0x2a55aa55a, 0xc33c0000000000000000c33cc324, 0x6996000000000000000269966196]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 3 227 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 227 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 227 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227
