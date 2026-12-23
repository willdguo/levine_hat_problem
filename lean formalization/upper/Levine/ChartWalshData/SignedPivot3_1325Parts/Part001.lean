import Levine.ChartWalshData.SignedPivot3_1325Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 4 0

def blocks := masks 7 4 [
  0x62006200620062005400370076000500520062006200710041003100410011,
  0x6c006c006c006c005a00090028006800590009004800780018004600160042]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x71007100710071007100220042002a00540004001100020022004200120004, fill 0x3801380138013801380167420a4218c2140878785501666667420a4266327878⟩,
  ⟨fill 0x6c006c006c006c002a00190014004d0079001900040019003c000800080008, fill 0x6af86af86af86af818c22a81782c3e8947812a8178782a8106887f807f807f80⟩,
  ⟨fill 0x2a002a002a002a0050004000500028004a0042002200500020003000410042, fill 0x18c218c218c218c26c706c246c707ea475c20a4267426c700124017039710a42⟩,
  ⟨fill 0x68003800200000000000000038007400000000, fill 0x12807ef001240000000000007ef0152c00000000⟩,
  ⟨fill 0x6000500000000000000079000000000000, fill 0x6d006c700000000000004781000000000000⟩], [
  ⟨0, 1, fill 0x194619461946194628502c0c08700c5015160b46414628300000000021150a42⟩,
  ⟨0, 2, fill 0x284c284c284c284c18422a010aa0000000002a0150cc2a010328000023841a81⟩,
  ⟨0, 3, fill 0x13300000000000000ad02d000000000⟩,
  ⟨0, 4, fill 0xc95142500000000000001cc000000000000⟩,
  ⟨1, 2, fill 0x38013801380138013801260a18c041201058284c5181232202820524221a1849⟩,
  ⟨1, 3, fill 0x6600000000000000000000032300000000⟩,
  ⟨1, 4, fill 0x489404ca0000000000000000000000000000⟩,
  ⟨2, 3, fill 0x1206000000000000000000000000054200000000⟩,
  ⟨2, 4, fill 0x108900000000000001aa000000000000⟩,
  ⟨3, 4, fill 0x66000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1325


namespace Levine.ChartWalshPrice.SignedPivot3_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 1325 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1325


namespace Levine.ChartWalshPrice.SignedPivot3_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1325


namespace Levine.ChartWalshPrice.SignedPivot3_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 1325 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1325
