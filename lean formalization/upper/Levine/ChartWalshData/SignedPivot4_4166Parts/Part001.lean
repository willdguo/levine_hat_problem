import Levine.ChartWalshData.SignedPivot4_4166Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xce00ad009d00eb00db002b]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x310031003100e200ea003100310031, fill 0x54015401540175020a82540154015401⟩,
  ⟨fill 0xe200e200ea0031003100fc00fc00fc, fill 0x750275020a8254015401148814881488⟩,
  ⟨fill 0xf400f400fc00fc00fc00e200ea00e2, fill 0x6b086b0814881488148875020a827502⟩,
  ⟨fill 0xa000a0006800680078006000680068, fill 0x112011207c847c847c9003047c847c84⟩,
  ⟨fill 0xa800a000a8002800a80028, fill 0x6ea011206ea07ec06ea07ec0⟩,
  ⟨fill 0xa0000000a8, fill 0x112000006ea0⟩], [
  ⟨0, 1, fill 0x5028502800003554000050e044a644f4⟩,
  ⟨0, 2, fill 0x51d651d644b655550a14000000000000⟩,
  ⟨0, 3, fill 0x15de15de000000000000036200000000⟩,
  ⟨0, 4, fill 0x149e00000000029c148e0000⟩,
  ⟨0, 5, fill 0x1516000014dc⟩,
  ⟨1, 2, fill 0x417541750a1444d444b241750a146001⟩,
  ⟨1, 3, fill 0x355435540000208a0000000048032802⟩,
  ⟨1, 4, fill 0x1502149a000016120a14⟩,
  ⟨1, 5, fill 0x151600001640⟩,
  ⟨2, 3, fill 0x31d731d7480300004803000000000000⟩,
  ⟨2, 4, fill 0x160215021606000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4166 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4166 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166
