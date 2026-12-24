import Levine.ChartWalshData.SignedPivot4_2642Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2642) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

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

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x820222a22a222222, 0x8040000000000000000000000000000084c4048408000000, 0x801000000000000000000000000000000646000000002222, 0x40500000000000000000000000000000109000a020002030, 0x20200001212, 0x1000000000000000000000000000001010242420203030, 0x404000000000000000000000000000000000000002020212, 0xc600a60003002100, 0x54020000000000000000000000000000550200a201221120, 0xc41200000000000000000000000000000384028423403100, 0x904000000000000000000000000000009006800401420120, 0x1002000000000000000000000000000001d006a00a400300, 0x45200000000000000000000000000008040800221422100, 0x14420000000000000000000000000000c010822403200300, 0x1200000000000000000000000000004100208429022100]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2642 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2642 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642
