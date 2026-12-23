import Levine.ChartWalshData.SignedPivot4_2912Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2912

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

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200020000000000020002000800200000aaaaaaaaa2aa, 0xcccc000000000000000400000000000000000400000804000000888cc8c8cccc, 0x9999000000000000000000100000000000020000000000000000222600006666, 0xd0d0000000000000000000100000000010000000100000200000b0306070f0f0, 0x8584000000000000000400000000000000000002000000000000181a00001a58, 0xc1c000000000000000200020000000010000400000000000000000020183c3c, 0x949000000000000000000000000000000000000100004000000000002029694, 0x9f00000000000000000000000000000010000400100004000000bf00fb00ed00, 0x8a5500000000000000020002000000000000000000000000000015aa51aa45aa, 0x13c4000000000000000400000000000010000000000000000000338c33c801cc, 0x4699000000000000000000100000000000000002100000200000992699628966, 0xfd00000000000000000001000000000000004000000000000000fb00a700de0, 0x5a85000000000000000400000000000000020000000804000000a51a205a2548, 0x200020000000000000000000800200000833443384128, 0x9649000000000000000000000000000000020002000000000000219669126980]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2912 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2912 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912
