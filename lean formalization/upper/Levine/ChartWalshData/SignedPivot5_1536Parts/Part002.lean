import Levine.ChartWalshData.SignedPivot5_1536Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1536

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1536 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1536


namespace Levine.ChartWalshPrice.SignedPivot5_1536

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1536 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1536


namespace Levine.ChartWalshPrice.SignedPivot5_1536

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x12c012c012c012c017600a301130113,
  0x11c00ac007c]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1710171017101710171017100390031, fill 0x5c015c015c015c015c015c012a815501⟩,
  ⟨fill 0x1f201f201f201f2013201a400ec00ec, fill 0x6d026d026d026d026e22720804880488⟩,
  ⟨fill 0xe400e400e400e40148019200b200b2, fill 0x7b087b087b087b0876806c4264026402⟩,
  ⟨fill 0x680048, fill 0x7ec07e90⟩], [
  ⟨0, 1, fill 0x19f819f819f819f8169c648224e044b0⟩,
  ⟨0, 2, fill 0xdf20df20df20df20f5a708824e03438⟩,
  ⟨0, 3, fill 0x208a208a⟩,
  ⟨1, 2, fill 0x1c411c411c411c411d45548124e044b0⟩,
  ⟨1, 3, fill 0x4830000⟩,
  ⟨2, 3, fill 0x24091089⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1536


namespace Levine.ChartWalshPrice.SignedPivot5_1536

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1536 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1536
