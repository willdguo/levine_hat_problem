import Levine.ChartWalshData.SignedPivot3_89Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 89) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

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

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 16 ![0x8a8aaaaa8aaa, 0xcc4ccccccccc, 0x64600006666, 0xd0d0e0e0c0b0, 0x4a4a4a5a, 0x1c1c2c2c2c3c, 0x86040696, 0x200df00ef00df00, 0x2158a45aa55aa, 0x200134c21cc33cc, 0x2994689261966, 0x20007c00ff00ff0, 0x28552a55a855a, 0x200c30cc33cc33c, 0x2081601162196]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 89 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 89 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89
