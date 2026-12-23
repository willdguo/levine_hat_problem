import Levine.ChartWalshData.SignedPivot3_993Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 3 (fastColumn 3 993) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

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

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 3 8 ![0x828200880000a0aaaaaa882a, 0xc4c000000808848ccccc4800, 0x8181464211880918242600006000, 0x10901010302070f0f030, 0x4080800018010100080000521a, 0x81c1c0c1018118083028343c1030, 0x404100090809000092860210, 0x1600000013001000ff00f300, 0xa045148200000211000055aa512a, 0x21c4028011041200100031cc0300, 0x200040211000009241000, 0xa00510010005021004800df00930, 0x1001100500008402a510811a, 0x1403108004c3380120, 0x2184000001140000008669962910]


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 3 993 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns3 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 3 993 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993
