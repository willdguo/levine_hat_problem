import Levine.ChartWalshData.SignedPivot3_523Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 523) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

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

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0xaaaa0000082a0000aaaaaaaaaaaaa8aa, 0xcccc000000000004ccc88cc8cccccccc, 0x66620000000000046662000000006464, 0x1000f0f0207070f010e0, 0xa52500000000100000000a5200005848, 0x1430000400200013c380c18342c3c1c, 0x482800010000000016961416, 0x1000ff00a700ff00ff00, 0xaa550000000010000000000055aa55a0, 0x8c3300004832000133c8234833cc328c, 0x26100000401800018160816299669926, 0x7f00000083000000fd007d00ff00f30, 0xa55a0000001a0000855aa158a55a251a, 0xc32c000000000004c3388328c33c4234, 0x61920000000000044992219268966994]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 523 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 523 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523
