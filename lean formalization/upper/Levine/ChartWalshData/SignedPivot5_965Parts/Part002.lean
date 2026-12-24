import Levine.ChartWalshData.SignedPivot5_965Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x9e009e009e009e002e0125006501b5,
  0x1cb]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xf100f100f100f101f900d201120179, fill 0x70017001700170015181432238627581⟩,
  ⟨fill 0x152015201520152005a008800b100da, fill 0x392239223922392218a25b8071413ca2⟩,
  ⟨fill 0xe400e400e400e40064006401800180, fill 0x5d285d285d285d28792879287a007a00⟩], [
  ⟨0, 1, fill 0x5028502850285028137809785a085a08⟩,
  ⟨0, 2, fill 0x322632263226322612b20bc0505918de⟩,
  ⟨1, 2, fill 0x700570057005700513c10372185a50dd⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965


namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 965 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965


namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965


namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 965 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965
