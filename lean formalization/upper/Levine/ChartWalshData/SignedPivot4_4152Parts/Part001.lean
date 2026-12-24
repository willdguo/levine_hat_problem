import Levine.ChartWalshData.SignedPivot4_4152Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xea00ea00ea00ea00ea008a003a00a8000700930003008200a1003100110081,
  0x3a001600a2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d100d100d100d100110059001100e5001100b3001100e0003400880004, fill 0xc410c410c410c410c41554134c1554174495541744355415964780838807878⟩,
  ⟨fill 0x7400740074007400740034003400e0008800200034003400d100ca00d50040, fill 0x6608660866086608660878087808596438800064780878080c4140e674391e00⟩,
  ⟨fill 0x880088008800880088004000400040004000400040004800400059004000e1, fill 0x388038803880388038801e001e001e001e001e001e0061801e0034c11e000c31⟩,
  ⟨fill 0xc000c000c000c000c0000000000000000000f0000000000000004000000000, fill 0x59005900590059005900000000000000000059700000000000001e0000000000⟩], [
  ⟨0, 1, fill 0x1e001e001e001e0000001e0061801e0000001e000c17⟩,
  ⟨0, 2, fill 0x1c1e1c1e1c1e1c1e1c1e5808380e1854388018543888720a0c411e0035011e00⟩,
  ⟨0, 3, fill 0x1c1e1c1e1c1e1c1e1c1e00000000000000001e00000000000000540200000000⟩,
  ⟨1, 2, fill 0x451545154515451545155481350114c13501006135015303185400003880181c⟩,
  ⟨1, 3, fill 0x2495249524952495249500000000000000000000000000000000415900000000⟩,
  ⟨2, 3, fill 0x6815681568156815681500000000000000001424000000000000185200000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4152 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4152 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152
