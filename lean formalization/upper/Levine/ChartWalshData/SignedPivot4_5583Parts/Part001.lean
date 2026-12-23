import Levine.ChartWalshData.SignedPivot4_5583Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xee00ee00ee00ee00ee009e003b00e800c30081005100f40017007700f600d1,
  0x6a0059003900b80012]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1100110011001100110091009100110034006200a2009100d2009100910004, fill 0x5541554155415541554141414141554179086d02730241417872414141417878⟩,
  ⟨fill 0xe200e200e200e200e200e20034006200620034009100a2009100e800e20052, fill 0x79027902790279027902790279086d026d02790841417302414160e479026c72⟩,
  ⟨fill 0xc000c000c000c000c0002000e800c000c00048002000600020003000a000c0, fill 0x1e001e001e001e001e00016460e41e001e00758001640b640164017015641e00⟩,
  ⟨fill 0xb00000000000000000007000000000000000000000, fill 0x157000000000000000000b7000000000000000000000⟩], [
  ⟨0, 1, fill 0x1e001e001e001e001e0011d060541e001e001595035003d401ec017811c41e00⟩,
  ⟨0, 2, fill 0x190a190a190a190a190a4120611a0d0a0d971b1d4141430a4141406c511a0c13⟩,
  ⟨0, 3, fill 0x102e0000000000000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x15951595159515951595414141411595199d0f174120414140ea414141411819⟩,
  ⟨1, 3, fill 0x2ae00000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5583 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583


namespace Levine.ChartWalshPrice.SignedPivot4_5583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 5583 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5583
