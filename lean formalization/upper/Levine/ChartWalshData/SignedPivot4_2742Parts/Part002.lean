import Levine.ChartWalshData.SignedPivot4_2742Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2742) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2742


namespace Levine.ChartWalshPrice.SignedPivot4_2742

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

end Levine.ChartWalshPrice.SignedPivot4_2742


namespace Levine.ChartWalshPrice.SignedPivot4_2742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8aaa88a2882aa8aa, 0xccc80000000000000000000000000000ccccccc4cc0ccccc, 0x981900000000000000000000000000004666000000004466, 0xd0f00000000000000000000000000000d070c070c030a030, 0x84a500000000000000000000000000000000085200000012, 0xc3c00000000000000000000000000001c380c240c340438, 0x84800000000000000000000000000000000000080128412, 0xdc000000000000000000000000000000ce00cc004c00ed00, 0x8a11000000000000000000000000000054aa04a2442a45aa, 0x2c0000000000000000000000000000002cc00c4000c00cc, 0x9846882208228866, 0xef000000000000000000000000000000c700c700c300530, 0x8a40000000000000000000000000000801a045204022512, 0xc0340000000000000000000000000000c018c0344034013c, 0x966100000000000000000000000000004012081248120114]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2742


namespace Levine.ChartWalshPrice.SignedPivot4_2742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2742 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2742 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2742
