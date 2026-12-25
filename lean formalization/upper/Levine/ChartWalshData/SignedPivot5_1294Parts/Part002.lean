import Levine.ChartWalshData.SignedPivot5_1294Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1294 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1294


namespace Levine.ChartWalshPrice.SignedPivot5_1294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1294 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1294


namespace Levine.ChartWalshPrice.SignedPivot5_1294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1a601a6016500d5]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x51005100720172, fill 0x5501550166023402⟩,
  ⟨fill 0x72007200510108, fill 0x6602660255012d80⟩,
  ⟨fill 0x80008000801b0, fill 0x7f807f807f805524⟩,
  ⟨fill 0x1e401e401e40000, fill 0x2d082d082d080000⟩], [
  ⟨0, 1, fill 0x7a007a00790174c⟩,
  ⟨0, 2, fill 0xa2a0a2a00002588⟩,
  ⟨0, 3, fill 0x4ca04ca045e10000⟩,
  ⟨1, 2, fill 0xa1a3602⟩,
  ⟨1, 3, fill 0x45d145d14c900000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1294


namespace Levine.ChartWalshPrice.SignedPivot5_1294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1294 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1294
