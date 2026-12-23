import Levine.ChartWalshData.SignedPivot4_399Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x8e008e008e008e008e008e008e003800a500a400a200620061006300a40056,
  0xed00ca00d8]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x710071007100710071007100710071005200f100f100710092003100f10071, fill 0x5421542154215421542154215421542167224221422154217062556142215421⟩,
  ⟨fill 0xd200d200d200d200d200d200d2005a0071005200e40064006400e400520092, fill 0x712271227122712271227122712218a2542167226f08790879086f0867227062⟩,
  ⟨fill 0xe400e400e400e400e400e400e400980008000800d200d2003100d2006c0050, fill 0x6f086f086f086f086f086f086f0869847f807f80712271225561712206880144⟩,
  ⟨fill 0xa8000000a00000006000000000004800e4, fill 0x69b00000163000000170000000007ec06f08⟩,
  ⟨fill 0xa80000, fill 0x69b00000⟩], [
  ⟨0, 1, fill 0x454845484548454845484548454840b815c002a0417213a213a12122027844c4⟩,
  ⟨0, 2, fill 0x417241724172417241724172417200001439000043d8123833182518000001ca⟩,
  ⟨0, 3, fill 0x12a6000002a0000013a20000000002a04134⟩,
  ⟨0, 4, fill 0x2a00000⟩,
  ⟨1, 2, fill 0x44b144b144b144b144b144b144b14141056a12384221139132b205a102a00000⟩,
  ⟨1, 3, fill 0x136c00001161000013a20000000020b944b1⟩,
  ⟨1, 4, fill 0x20610000⟩,
  ⟨2, 3, fill 0x36a000001a90000000002930000⟩,
  ⟨2, 4, fill 0x2a00000⟩,
  ⟨3, 4, fill 0x208a0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 399 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 399 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399
