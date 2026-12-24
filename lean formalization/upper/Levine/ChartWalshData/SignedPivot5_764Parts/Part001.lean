import Levine.ChartWalshData.SignedPivot5_764Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_764

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xe9]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xd2, fill 0x6d22⟩,
  ⟨fill 0x64, fill 0x7928⟩,
  ⟨fill 0x1f1, fill 0x7c01⟩], [
  ⟨0, 1, fill 0x1c51⟩,
  ⟨0, 2, fill 0x18f8⟩,
  ⟨1, 2, fill 0xcf2⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_764


namespace Levine.ChartWalshPrice.SignedPivot5_764

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 764 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_764


namespace Levine.ChartWalshPrice.SignedPivot5_764

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 1) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_764


namespace Levine.ChartWalshPrice.SignedPivot5_764

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 764 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_764
