import Levine.ChartWalshData.SignedPivot4_1378Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1378

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9f001f00fe009d00ec00db00d900d80036005500540012]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x710071007100710071007100f100d2007100f100520071007100d200710061, fill 0x52015201520152015201520109013a62520109016162520152013a6252015205⟩,
  ⟨fill 0xd200d200d200d2001200d200d2007100d200240024005200d200b100d20024, fill 0x3a623a623a623a6266623a623a6252013a627828782861623a620e013a627828⟩,
  ⟨fill 0x2400240024002400d0006c002400e4002400d200900024004800d0008800d2, fill 0x78287828782878285c0400a87828242878283a625b04782878805c0424803a62⟩,
  ⟨fill 0x58009000d000000090000000900000000000d00000, fill 0x78845b045c0400005b0400005b04000000005c040000⟩], [
  ⟨0, 1, fill 0x5028502850285028558c50280da0502850280da0490450285d881c8c708816a2⟩,
  ⟨0, 2, fill 0x16a216a216a216a2468a00a60da0000016a20da0482946a01b020e8924065028⟩,
  ⟨0, 3, fill 0x16880000530100000000000000000000000016880000⟩,
  ⟨1, 2, fill 0x5301530153015301530100004a1505a652114a0545a3510453011b0200005301⟩,
  ⟨1, 3, fill 0x53014589168800000303000000000000000053010000⟩,
  ⟨2, 3, fill 0x303000000004589000003030000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1378


namespace Levine.ChartWalshPrice.SignedPivot4_1378

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1378 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1378


namespace Levine.ChartWalshPrice.SignedPivot4_1378

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1378


namespace Levine.ChartWalshPrice.SignedPivot4_1378

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 1378 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1378
