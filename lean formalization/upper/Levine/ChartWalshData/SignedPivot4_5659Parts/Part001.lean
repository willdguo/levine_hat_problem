import Levine.ChartWalshData.SignedPivot4_5659Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0x3f00a50065]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xe200e200e200e2, fill 0x7822782278227822⟩,
  ⟨fill 0xf4005400e00008, fill 0x662871281e447f80⟩,
  ⟨fill 0x60008000940054, fill 0xa4014046c687128⟩,
  ⟨fill 0xa000c000000000, fill 0x17001d4000000000⟩], [
  ⟨0, 1, fill 0x19d519d508e9113c⟩,
  ⟨0, 2, fill 0x142019d519d5⟩,
  ⟨0, 3, fill 0x8e9051c00000000⟩,
  ⟨1, 2, fill 0xe97142019a31877⟩,
  ⟨1, 3, fill 0x12740c8700000000⟩,
  ⟨2, 3, fill 0xe97000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5659 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 4) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 5659 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659
