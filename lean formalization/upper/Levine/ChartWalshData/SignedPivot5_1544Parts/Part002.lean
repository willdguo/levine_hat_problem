import Levine.ChartWalshData.SignedPivot5_1544Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1544 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1544


namespace Levine.ChartWalshPrice.SignedPivot5_1544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1544 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1544


namespace Levine.ChartWalshPrice.SignedPivot5_1544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x19901a501950135]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb200b200b200b2, fill 0x6402640264026402⟩,
  ⟨fill 0x1a4003100310008, fill 0x6e08550155017f80⟩,
  ⟨fill 0x31000800080150, fill 0x55017f807f801504⟩,
  ⟨fill 0x180018000e400e4, fill 0x162016207b087b08⟩], [
  ⟨0, 1, fill 0x25f061dc244c⟩,
  ⟨0, 2, fill 0x34800339000025f0⟩,
  ⟨0, 3, fill 0x548146c845f125f0⟩,
  ⟨1, 2, fill 0x2222222222222758⟩,
  ⟨1, 3, fill 0x46c846842136⟩,
  ⟨2, 3, fill 0x460c0000000007d2⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1544


namespace Levine.ChartWalshPrice.SignedPivot5_1544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1544 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1544
