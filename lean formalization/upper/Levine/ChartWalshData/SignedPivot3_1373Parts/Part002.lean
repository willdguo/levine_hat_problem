import Levine.ChartWalshData.SignedPivot3_1373Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 1373) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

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

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xaaaa000028a82a2a20280a0a, 0xc8c8c4cc000000008c844c4c4048484c, 0x898906462424000000000000, 0xf0f0e0e0e0e01050b0b0707070705050, 0x21210000484a00001818000000001012, 0x1818242c838000000000000010381014, 0x9490000292916160000161600001216, 0xfb00e7006f000000a9007e0053005b00, 0x2a5100004522140a00000000512a510a, 0x13c823cc0000124c318c02443348134c, 0x2190000240100009824186211621906, 0xad007e00d6000000db00a5003700a50, 0xa542045aa510245a005a001a, 0xc238c32c0000021c813c42384318431c, 0x2680000862100002194081460124914]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 1373 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 1373 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373
