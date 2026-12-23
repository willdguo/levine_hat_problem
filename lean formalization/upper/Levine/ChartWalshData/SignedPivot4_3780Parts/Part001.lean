import Levine.ChartWalshData.SignedPivot4_3780Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcc009c00fa003900c8007200f10051,
  0x9c009c0032]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x22002200220022002200220022002200110022003400aa0011003400aa0004, fill 0x6602660266026602660266026602660255416602780848825541780848827878⟩,
  ⟨fill 0x34003400340034003400340034003400220034002200340022002200340088, fill 0x7808780878087808780878087808780866027808660278086602660278082e80⟩,
  ⟨fill 0x88008800880088008800880088008800b400d000c00091003400d000190022, fill 0x2e802e802e802e802e802e802e802e802908541054040441780854102ac16602⟩,
  ⟨fill 0x880000000000c00000000000000000, fill 0x2e800000000054040000000000000000⟩,
  ⟨fill 0x680000000000000000, fill 0x7ae00000000000000000⟩], [
  ⟨0, 1, fill 0x2a802a802a802a802a802a802a802a80073c54b554b550b0708854b028956307⟩,
  ⟨0, 2, fill 0x693c693c693c693c693c693c693c693c00007088643300006402642268182a80⟩,
  ⟨0, 3, fill 0x46020000000058380000000000000000⟩,
  ⟨1, 2, fill 0x63366336633663366336633663366336098164277088046454b570884892690d⟩,
  ⟨1, 3, fill 0x4c08000000004d010000000000000000⟩,
  ⟨1, 4, fill 0xd30000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3780 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3780 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780
