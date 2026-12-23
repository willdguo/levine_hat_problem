import Levine.ChartWalshData.SignedPivot4_492Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_492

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

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8000000080000000000000008a0aaa0aaaa0aaa0aaa2aa88a, 0x8000000080000000000000008c4ccc48cc84cc84ccc4cc88c, 0x64260000604600006006, 0x1000000000000000000000001000001000d0a0f0b0f050f0d0f0f0f050, 0x10000000008000000010000001000000001504a500a00000000525a525a, 0x10000000008000000010000001000000001342c342c00000000343c301c, 0x1000000000000000000000001000001000948294969216929692969216, 0x10000000000000000000000010000001000f500f500fa00fa006e00f100, 0x100000000000000008000001000000000100000000502a500a500a510a, 0x100000000000000008000001000000000100000000324c320c304c3144, 0x10000000000000000000000010000001000916691269866984608269144, 0x5e005b00a700ad00ef00ad0, 0x10000000000000008850aa502a05aa052005aa05a, 0x10000000000000008c1284124c23cc2144238c214, 0x618661946816689468966896]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 492 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 492 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_492


namespace Levine.ChartWalshPrice.SignedPivot4_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_492
