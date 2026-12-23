import Levine.ChartWalshData.SignedPivot5_3481Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1bd01bd019b019a01b801a800e80053,
  0x1ec]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xa200a2013900f1013900f101390131, fill 0x600260027a8152017a8152017a810501⟩,
  ⟨fill 0xf100f100b400b4017c00a200b40174, fill 0x520152017e087e08568860027e082908⟩,
  ⟨fill 0xb400b4014800a2014800b40148016a, fill 0x7e087e082ea060022ea07e082ea04882⟩,
  ⟨fill 0xc800c8000000c8000000c800000108, fill 0x78847884000078840000788400002f84⟩,
  ⟨fill 0x1480148000001480000014800000088, fill 0x2ea02ea000002ea000002ea0000079a0⟩], [
  ⟨0, 1, fill 0x6258625806e46a740da0624806e00d06⟩,
  ⟨0, 2, fill 0x6a746a74175c621814d86a74175c0888⟩,
  ⟨0, 3, fill 0x8880888000008880000088800000000⟩,
  ⟨0, 4, fill 0x61d561d500004292000042c20000058e⟩,
  ⟨1, 2, fill 0x6a746a7412916a7419d56a74129509b5⟩,
  ⟨1, 3, fill 0x88808880000000000000888000004b3⟩,
  ⟨1, 4, fill 0x42d242d200002347000061d500000913⟩,
  ⟨2, 3, fill 0x88800000000000041f9⟩,
  ⟨2, 4, fill 0x23072307000061d50000231700000888⟩,
  ⟨3, 4, fill 0x44d1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3481 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 5 3481 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481
