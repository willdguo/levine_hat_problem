import Levine.ChartWalshData.SignedPivot4_3750Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xcd006a00650042]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d100d100d10022001100e20011, fill 0x5a415a415a415a416602554169025541⟩,
  ⟨fill 0x22002200220022001900f400d10034, fill 0x66026602660266022ac177085a417808⟩,
  ⟨fill 0x3400340034003400c00022000800e2, fill 0x78087808780878080f0066027f806902⟩,
  ⟨fill 0xc800340000, fill 0x708078080000⟩], [
  ⟨0, 1, fill 0x693c693c693c693c0f083636389c49b6⟩,
  ⟨0, 2, fill 0x63366336633663362a3d16bc000058bc⟩,
  ⟨0, 3, fill 0x312a19b40000⟩,
  ⟨1, 2, fill 0x4a814a814a814a81260224a100005181⟩,
  ⟨1, 3, fill 0x33342a800000⟩,
  ⟨2, 3, fill 0x321d03370000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3750 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3750 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750
