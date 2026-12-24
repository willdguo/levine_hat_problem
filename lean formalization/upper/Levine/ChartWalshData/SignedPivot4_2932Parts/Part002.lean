import Levine.ChartWalshData.SignedPivot4_2932Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2932) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2932


namespace Levine.ChartWalshPrice.SignedPivot4_2932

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

end Levine.ChartWalshPrice.SignedPivot4_2932


namespace Levine.ChartWalshPrice.SignedPivot4_2932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000288000028202a228a22, 0x400400000000000000000000000000408c0000c804cc00cc00, 0x40000000000001000200000000000062020000602400004402, 0x40000000000000000000000000000030e00000c030e030e030, 0x400400000000010002000000000000024a0000481000000a12, 0x2c0000000004102c10, 0x200000000000010800000000082120412, 0x1000000000000000100000000000000330000002c004600ce00, 0x100000000000000000000000000000000000000042204220422, 0x10000000000000000000000200020000000, 0x40000000001000000000000000011060000882280020002, 0x40000000000010000000000000003e000000c300c300e30, 0x10000000000000000004a000084128412a410, 0x1000000000000000100000000000000422800000034c210c010, 0x100000000000000000000000000000061840000001628026010]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2932


namespace Levine.ChartWalshPrice.SignedPivot4_2932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2932 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2932 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2932
