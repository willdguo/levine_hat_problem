import Levine.ChartWalshData.SignedPivot4_2546Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2546) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2546


namespace Levine.ChartWalshPrice.SignedPivot4_2546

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

end Levine.ChartWalshPrice.SignedPivot4_2546


namespace Levine.ChartWalshPrice.SignedPivot4_2546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000080aa8a22882288228a22, 0xc488cc448c40cc04cc44, 0x20000000004224646000000004644, 0xc0b00050007040308030, 0x10000000040180000001200000010, 0x428083004300c240c34, 0x10000000080800000000000120016, 0xc400ce008c00cc00ce00, 0x10000000000004402002200224420, 0x244004000040244, 0x10000000000008866884088228866, 0x4b0087004700c300c20, 0x200000000841a0052005200020412, 0xc0280010003040048034, 0x20000000040820012001000120004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2546


namespace Levine.ChartWalshPrice.SignedPivot4_2546

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2546 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2546 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2546
