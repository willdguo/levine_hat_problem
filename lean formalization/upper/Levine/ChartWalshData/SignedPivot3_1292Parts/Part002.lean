import Levine.ChartWalshData.SignedPivot3_1292Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 1292) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem planes0_ok : Section.scoreCheck 3 exterior0 planes0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xa2a2000082822a2a82822a2a28a88a82, 0x84844c4c80c44c444cc44484, 0x80906242062600000246000000000602, 0xa0c06040108060600000707070f0d010, 0x2520101101200000000525a00005212, 0x8280430314342c2400000000141c0c14, 0x200202000002020000040400000616, 0x4b0096002d00000065007600cf00, 0x8214284014a2412a00000000548a4582, 0x22c00000128423480000334c12c41284, 0x80660142900609240000116610661006, 0xb4004b00f6003d009500ed00410, 0x2a44a01000000008152255024528412, 0x2843000000008314432c423c0104, 0x20964902009669060196690648164912]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 1292 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1292 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292
