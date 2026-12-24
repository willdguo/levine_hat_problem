import Levine.ChartWalshData.SignedPivot4_5019Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 5019 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 5019 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xfe00ad001d00db00a80056002500840063]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x54005400540054005400540054005c00f90054005400540008000800110021, fill 0x7e087e087e087e087e087e087e08018857817e087e087e087f807f8055415411⟩,
  ⟨fill 0x800080008000800080008000800d8006800d800d800c8002000b400080084, fill 0x7f807f807f807f807f807f807f80039078a0039003900384014403487f800218⟩,
  ⟨fill 0x60006000600060006000600060006000e000600068006800b4008000b40008, fill 0x72007200720072007200720072007207d40072078a078a003487a6003487f80⟩,
  ⟨fill 0xe000e000e000e000e000e000e000e8000000e000e000e00080000000000060, fill 0x7d407d407d407d407d407d407d4002c000007d407d407d407a60000000000720⟩,
  ⟨fill 0xe0, fill 0x7d40⟩], [
  ⟨0, 1, fill 0x65406540654065406540654065401e0195c072401e001e003480a7503480000⟩,
  ⟨0, 2, fill 0xb950b950b950b950b950b950b95039018bc06540ac50ac10324034807b4051c⟩,
  ⟨0, 3, fill 0x7b407b407b407b407b407b407b40390000007240b250b2103480000000010dc⟩,
  ⟨0, 4, fill 0x51c⟩,
  ⟨1, 2, fill 0x3480348034803480348034803480348118103480348034801e00b9505410355⟩,
  ⟨1, 3, fill 0x51c051c051c051c051c051c051c02a80000072402a802a80348000000000355⟩,
  ⟨1, 4, fill 0x2b5⟩,
  ⟨2, 3, fill 0xb950b950b950b950b950b950b9503900000051c098d098902c4000000001b49⟩,
  ⟨2, 4, fill 0x501⟩,
  ⟨3, 4, fill 0xb88⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5019 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019
