import Levine.ChartWalshData.SignedPivot5_2556Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2556 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2556


namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2556 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2556


namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x142014201420195,
  0xac00ac008c00f9]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x390039003101b1, fill 0x2a812a8155013001⟩,
  ⟨fill 0x1ec01ec01e40130, fill 0x618861881e086044⟩,
  ⟨fill 0x1c801c8008801a0, fill 0x19a019a07a906550⟩,
  ⟨fill 0x1c0, fill 0x6620⟩,
  ⟨fill 0xc4, fill 0x7e48⟩], [
  ⟨0, 1, fill 0x9e009e0527030ea⟩,
  ⟨0, 2, fill 0x21ca21ca162a0464⟩,
  ⟨0, 3, fill 0x348e⟩,
  ⟨1, 2, fill 0x2893289354210000⟩,
  ⟨1, 3, fill 0x22cb⟩,
  ⟨1, 4, fill 0x1221⟩,
  ⟨3, 4, fill 0x10d5⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2556


namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2556 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2556
