import Levine.ChartWalshData.SignedPivot5_2498Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2498 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2498


namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2498 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2498


namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0xc20012,
  0x1250054]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xf10108, fill 0x7c012b80⟩,
  ⟨fill 0xc80172, fill 0x56803302⟩,
  ⟨fill 0x1b20044, fill 0x1a027948⟩], [
  ⟨0, 1, fill 0x1b121d29⟩,
  ⟨0, 2, fill 0x16881703⟩,
  ⟨1, 2, fill 0x1d010ba1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2498


namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2498 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2498
