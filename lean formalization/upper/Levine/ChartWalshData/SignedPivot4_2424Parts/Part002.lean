import Levine.ChartWalshData.SignedPivot4_2424Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2424

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2424) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2424


namespace Levine.ChartWalshPrice.SignedPivot4_2424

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

end Levine.ChartWalshPrice.SignedPivot4_2424


namespace Levine.ChartWalshPrice.SignedPivot4_2424

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x28080000000000000000000000000080000822088202802208228820, 0x400000000000000000000000800008004c8c0084004800c800, 0x9080040000000000000000000000000000000000602000000004020, 0x40000000000000000000000000100020409010803040304010, 0x21040040040000000000000000001000000002480000001200000810, 0xc00000400000000000000000010000000200c1c1004300c300830, 0x40000000000000000000000000000100002040000000004020010, 0x3a00010004000000000000000000100010002300860084004800c800, 0x11080100000000000000000000000000000000001402042240224100, 0x8000000000000000000000000000000000000000200000000000000, 0x22080000040000000000000000001000100001449802800208208120, 0x300c000000000000000000000000008000000240041004300c300820, 0x12000000000000000000000000000000000821488412841204100100, 0x20c01000000000000000000000000000008030c8010803040304030, 0x21040100000000000000000000000080000020040812001240120910]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2424


namespace Levine.ChartWalshPrice.SignedPivot4_2424

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2424 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2424 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2424
