import Levine.ChartWalshData.SignedPivot3_778Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 3 16 ![0x2aaaa0000000000000000aa2aaaaa, 0x40cc8c0000000000000000cc4ccccc, 0x1006626000000000000000000006662, 0x40f0b00000000000000000f070b0f0, 0x1005a1a00000000000000000000185a, 0x3c3c00000000000000003c3c3c3c, 0x29696000000000000000096069496, 0x10000000000000000000000ff007b00, 0x40aa050000000000000000552a51aa, 0x2cc210000000000000000134c23cc, 0x6608000000000000000099660142, 0x2100d00000000000000000e700bf0, 0x240000000000000000a05aa10a, 0x10000000000000000000000c33c833c, 0x401409000000000000000069160996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 3 778 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 778 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 778 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778
