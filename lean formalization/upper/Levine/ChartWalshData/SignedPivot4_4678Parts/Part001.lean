import Levine.ChartWalshData.SignedPivot4_4678Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x2d002d002d002d002d002d002d002d000d004b00c40094004400d200d100f5,
  0xfb]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xc200c200c200c200c200c200c200c200c20039003100910031009100c20011, fill 0x5602560256025602560256025602560256022b81540171215401712156025541⟩,
  ⟨fill 0xdc00dc00dc00dc00dc00dc00dc00dc003900dc00c2006200920074007400ca, fill 0x378837883788378837883788378837882b8137885602732242126d286d282982⟩,
  ⟨fill 0x28002800280028002800280028002800dc00c20008000800080008000800dc, fill 0x7ec07ec07ec07ec07ec07ec07ec07ec0378856027f807f807f807f807f803788⟩,
  ⟨fill 0xa800a800a800a800a800a800a800a800a0004800e0007400d4000000e000a0, fill 0x5aa05aa05aa05aa05aa05aa05aa05aa025206b8431246d284808000031242520⟩,
  ⟨fill 0x7400000000000000000000, fill 0x6d2800000000000000000000⟩], [
  ⟨0, 1, fill 0x42e142e142e142e142e142e142e142e1075c0e20141c01e046a815c012152538⟩,
  ⟨0, 2, fill 0x63506a8000000000a0a057800000000⟩,
  ⟨0, 3, fill 0x6dd06dd06dd06dd06dd06dd06dd06dd075c0000142001e04ca2000006193118⟩,
  ⟨0, 4, fill 0x142000000000000000000000⟩,
  ⟨1, 2, fill 0x48034803480348034803480348034803036242940000056c0c29117703620000⟩,
  ⟨1, 3, fill 0xe550e550e550e550e550e550e550e55075c4803122906354a81000015c00598⟩,
  ⟨1, 4, fill 0x63500000000000000000000⟩,
  ⟨2, 3, fill 0x5570000036203620623000003621097⟩,
  ⟨2, 4, fill 0x36200000000000000000000⟩,
  ⟨3, 4, fill 0x15c000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4678 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4678 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678
