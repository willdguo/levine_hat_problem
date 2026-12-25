import Levine.ChartWalshData.SignedPivot4_3844Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xac00ac00180054]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x79007900790071, fill 0x2f812f812f815001⟩,
  ⟨fill 0x2a002a00220022, fill 0x1982198266026602⟩,
  ⟨fill 0x340034003c0008, fill 0x7808780807887f80⟩,
  ⟨fill 0x9800f0, fill 0x1d906750⟩,
  ⟨fill 0xa0, fill 0x6260⟩], [
  ⟨0, 1, fill 0x3848384806545280⟩,
  ⟨0, 2, fill 0x18f618f62a800326⟩,
  ⟨0, 3, fill 0x4e251a6⟩,
  ⟨1, 2, fill 0x28c128c122911119⟩,
  ⟨1, 3, fill 0x6cd43e9⟩,
  ⟨1, 4, fill 0x654⟩,
  ⟨2, 3, fill 0xaa7124f⟩,
  ⟨2, 4, fill 0x654⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3844 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 4) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3844 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844
