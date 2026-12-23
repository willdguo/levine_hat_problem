import Levine.ChartWalshData.SignedPivot4_2062Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2062) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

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

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x80000000000aaaa08a002aa02a000, 0x8000000004088880c8004c0048004, 0x40202204000000002004, 0x1000000000000000000000000000101000000000009000b000a000e000b010, 0x100000000000000000100000000001000000000000010080000000200001010, 0x100000000000000000100000000001000000000000010080000000028042014, 0x10000000000000000000000000001010000000000090029004800682068014, 0x10000000000000000000000000001001000000000009000f2008000ba00b000, 0x10000000000000000000000000010000000000000000004008000250021000, 0x1000000000000000000000000001000000000000000000220c204430042004, 0x100000000000000000000000000010010000000000090021004804610048004, 0xa00800004000000000, 0x1000000000000000800000000000aa0008042a000a000, 0x100000000000000080000000040284004800402048004, 0x40806804200468022004]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2062 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2062 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2062
