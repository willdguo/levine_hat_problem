import Levine.ChartWalshData.SignedPivot4_4198Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xef00ef009f00eb004b004800a10091]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x31003100a200310039003100a20042, fill 0x54015401570254012b81540157026422⟩,
  ⟨fill 0xbc00bc00bc00b400b400a200b400b4, fill 0x36883688368849084908570249084908⟩,
  ⟨fill 0x280028007800aa006800b400080008, fill 0x7ec07ec07c9028827c8449087f807f80⟩,
  ⟨fill 0xe800e8000000600000006800e00031, fill 0x4ca04ca00000030400007c8433205401⟩,
  ⟨fill 0x280000000000000000, fill 0x7ec00000000000000000⟩,
  ⟨fill 0xe80000000000000000, fill 0x4ca00000000000000000⟩], [
  ⟨0, 1, fill 0x44e244e244b04c6248b444080b9445c4⟩,
  ⟨0, 2, fill 0x68d0888494a00002828115d⟩,
  ⟨0, 3, fill 0x14ca14ca000000000000440861817088⟩,
  ⟨0, 5, fill 0x50ca0000000000000000⟩,
  ⟨1, 2, fill 0x480348034606000009c14c3400000000⟩,
  ⟨1, 3, fill 0x1c421c420000000000000d41439745c4⟩,
  ⟨1, 4, fill 0x4830000000000000000⟩,
  ⟨1, 5, fill 0x41970000000000000000⟩,
  ⟨2, 3, fill 0x45420000215e⟩,
  ⟨3, 5, fill 0x3480000000000000000⟩,
  ⟨4, 5, fill 0x12150000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4198 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198


namespace Levine.ChartWalshPrice.SignedPivot4_4198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4198 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4198
