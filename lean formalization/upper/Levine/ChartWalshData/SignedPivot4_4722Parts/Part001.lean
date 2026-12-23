import Levine.ChartWalshData.SignedPivot4_4722Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xdf00df00de008e00dd00dc009c008c009b000b00da00d8009800d400520016,
  0x28]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x6200620062003100e200b100b10062003100b9007400e2006200e200f40069, fill 0x7122712271225401372212011201712254016d816f2837227122372229283d91⟩,
  ⟨fill 0xf400f400f400e200f400e2006200f400f400f40062007400f400080088003a, fill 0x292829282928372229283722712229282928292871226f2829287f80398018b2⟩,
  ⟨fill 0x880088008800f4008800f40074008800e200ea00880088008800f4006200c0, fill 0x3980398039802928398029286f283980372248a2398039803980292871225004⟩,
  ⟨fill 0x880000008800880000008800000000000000000000000000a8, fill 0x39800000398039800000398000000000000000000000000038c0⟩,
  ⟨fill 0x80, fill 0x4600⟩], [
  ⟨0, 1, fill 0x19d519d519d5000019d50000135019d5149008a219d519d519d50968117236c4⟩,
  ⟨0, 2, fill 0x9680968096814800968128400000968000009681177096809680bd119d000d8⟩,
  ⟨0, 3, fill 0x1350000000000000000000000000000000001696⟩,
  ⟨1, 2, fill 0x1177117711770d5511770b510a8511770d4509c1096811771177037309685258⟩,
  ⟨1, 3, fill 0x968000009681835000011770000000000000000000000002099⟩,
  ⟨1, 4, fill 0x4405⟩,
  ⟨2, 3, fill 0x1177000011770227000009680000000000000000000000005280⟩,
  ⟨3, 4, fill 0x4405⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4722 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722


namespace Levine.ChartWalshPrice.SignedPivot4_4722

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4722 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4722
