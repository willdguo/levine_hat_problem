import Levine.ChartWalshData.SignedPivot5_3182Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x139013900f90069]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x162016201620162, fill 0x702070207020702⟩,
  ⟨fill 0x740074007c0174, fill 0x7908790806881908⟩,
  ⟨fill 0x1d001d001f901f9, fill 0x651065104f814f81⟩,
  ⟨fill 0x108010801d801c8, fill 0x1f801f801a901a84⟩], [
  ⟨0, 1, fill 0x2571257103850b41⟩,
  ⟨0, 2, fill 0x2325232500000bf4⟩,
  ⟨0, 3, fill 0x6ad03c9⟩,
  ⟨1, 2, fill 0xda00da009760bf4⟩,
  ⟨1, 3, fill 0xe2509c3⟩,
  ⟨2, 3, fill 0xa0a0a0a00000a0a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3182 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 4) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 3182 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182
