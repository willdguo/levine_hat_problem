import Levine.ChartWalshData.SignedPivot5_423Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_423

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x510011,
  0x1c20182]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1a40064, fill 0x1e487808⟩,
  ⟨fill 0x80008, fill 0x7f807f80⟩,
  ⟨fill 0x3101f1, fill 0x55413301⟩,
  ⟨fill 0x180, fill 0x6620⟩], [
  ⟨0, 1, fill 0x5673302⟩,
  ⟨0, 2, fill 0x7801982⟩,
  ⟨0, 3, fill 0x2a80⟩,
  ⟨1, 2, fill 0x6481e02⟩,
  ⟨1, 3, fill 0x2b03⟩,
  ⟨2, 3, fill 0x780⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_423


namespace Levine.ChartWalshPrice.SignedPivot5_423

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 423 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_423


namespace Levine.ChartWalshPrice.SignedPivot5_423

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 2) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_423


namespace Levine.ChartWalshPrice.SignedPivot5_423

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 423 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_423
