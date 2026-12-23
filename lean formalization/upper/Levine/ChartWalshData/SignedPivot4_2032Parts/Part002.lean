import Levine.ChartWalshData.SignedPivot4_2032Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2032) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2032


namespace Levine.ChartWalshPrice.SignedPivot4_2032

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

end Levine.ChartWalshPrice.SignedPivot4_2032


namespace Levine.ChartWalshPrice.SignedPivot4_2032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200020822882288028022, 0x4000000400000004004c00cc00cc00c400, 0x4000000400000200004422000000004422, 0x400000000000000000c0304030c030c030, 0x4000000000000000020000081200004012, 0x4000000000004300410, 0x8012041080128412, 0x1000000000000000400c8008c00cc00c400, 0x10000000000000000004022442244000422, 0x0, 0x28822882008028002, 0x400000004000c3004300c300430, 0x400000200000412041204120412, 0x100000000000000000040300030c0304030, 0x10000000000000200024812481048000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2032


namespace Levine.ChartWalshPrice.SignedPivot4_2032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2032 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2032 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2032
