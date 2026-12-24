import Levine.ChartWalshData.SignedPivot4_3227Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3227 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3227


namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3227 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3227


namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 1 0

def blocks := masks 8 1 [
  0xd800e2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb200a4, fill 0x5121b18⟩,
  ⟨fill 0x240008, fill 0x78187f80⟩,
  ⟨fill 0x900032, fill 0x63146612⟩,
  ⟨fill 0x880000, fill 0x1c800000⟩], [
  ⟨0, 1, fill 0x21740656⟩,
  ⟨0, 2, fill 0x24900780⟩,
  ⟨1, 2, fill 0x990037c⟩,
  ⟨2, 3, fill 0xc6a0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3227


namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3227 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3227
