import Levine.ChartWalshData.SignedPivot4_204Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 204) exterior0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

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

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0xa0082000202002a00aa002800000000080020002808a8002808a800aa, 0x4000400804800400000400400000000000000408000000080c8804004c880488, 0x200000402000000008010000000000400000000000000442000000020, 0x40005000008000000000000000100000000000000020002010a050a050201020, 0x20000000400000000000000000000000000000000000010001000, 0x100004000400020002400201000100000000000000001420142814001020, 0x200800400000028402801280100000000000000001480148014801482, 0x2002a002a00280000000000000001001d00150044001400, 0x15a05528048010a2, 0x4000400204020000000000000010000000000000000001001000100010001000, 0x400400000000000000000002000201820100010201020, 0x4000500a000000020004000000000000000004000000010001a000a00c800080, 0x8010000000000408000000080508040004080408, 0x100204020402000028402801280100000008002001280128412840280028, 0x800000400020002408201000100000000000000000180018008800082]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 204 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 204 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204
