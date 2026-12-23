import Levine.ChartWalshData.SignedPivot4_4807Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x6c006c006c006c006c006c006c006c004c00ab008b00c60062003100b40024,
  0xdc00880018]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x110011001100110011001100110011006a001900b100110011003800650019, fill 0x554155415541554155415541554155411cc22ac11441554155417ed028092ac1⟩,
  ⟨fill 0x62006200620062006200620062006200d4007c0074006200740048001600c2, fill 0x634263426342634263426342634263423c4802c87d4863427d487be01e0a2242⟩,
  ⟨fill 0xd400d400d400d400d400d400d400d400e800c200c200080008008800a8007c, fill 0x3c483c483c483c483c483c483c483c483ae0224222427f807f803fc43e8002c8⟩,
  ⟨fill 0x280020000000c2000000000040, fill 0x7ec4014400002242000000000460⟩,
  ⟨fill 0x40000000000000000000000098, fill 0x460000000000000000000003fd0⟩], [
  ⟨0, 1, fill 0x245c245c245c245c245c245c245c245c20f528022196079401d6054f2a800000⟩,
  ⟨0, 2, fill 0x21d621d621d621d621d621d621d621d6245c0000245c03420354416b0a0a2802⟩,
  ⟨0, 3, fill 0x5ca00000354000000000282⟩,
  ⟨0, 4, fill 0x282000000000000000000000000⟩,
  ⟨1, 2, fill 0x5f505f505f505f505f505f505f505f504d620f505b505692123445b280d20f5⟩,
  ⟨1, 3, fill 0xc212423000020f5000000000654⟩,
  ⟨1, 4, fill 0x4d60000000000000000000004a9⟩,
  ⟨2, 3, fill 0x4a921e90000215c0000000004d6⟩,
  ⟨2, 4, fill 0x654000000000000000000000c21⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4807 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4807 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807
