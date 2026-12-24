import Levine.ChartWalshData.SignedPivot4_146Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_146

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

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200022222aa080a8822a02200, 0x400000000000084c4cc4848c0c4848440, 0x400000002000026660000424000000644, 0x10000000a0e070505010e0800050, 0x212420000000042000250, 0x1000000034241018000804242004, 0x1610101084848214, 0x100000009600de005b00e7008400, 0x5008418845200500, 0x400001000000003843248038801042144, 0x400000000000291229840190080000140, 0x7800250015007800550, 0x20000850204480148a500a550, 0x81244218400841240114, 0x2000201066010401041840004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 146 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 146 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_146


namespace Levine.ChartWalshPrice.SignedPivot4_146

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_146
