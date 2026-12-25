import Levine.ChartWalshData.SignedPivot5_3775Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3775

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3775 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3775


namespace Levine.ChartWalshPrice.SignedPivot5_3775

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3775 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3775


namespace Levine.ChartWalshPrice.SignedPivot5_3775

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x176017601f50191016101f501d20032,
  0x15b01440144]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb100b1012201c20122012200b100b1, fill 0x440144014e025a424e024e0244014401⟩,
  ⟨fill 0x162016200080048013400c800080008, fill 0x4b024b027f807a8050086b847f807f80⟩,
  ⟨fill 0x8000800c000d00008014001c20162, fill 0x7f807f80140414107f802d205a424b02⟩,
  ⟨fill 0x1340134013401e000e0000001400134, fill 0x5008500850083c60144000002d205008⟩], [
  ⟨0, 1, fill 0x45dc45dc442c307c54b40d614718112a⟩,
  ⟨0, 2, fill 0x117a117a54f0170944680b4446a8458c⟩,
  ⟨0, 3, fill 0x54a654a654f0259054b40000459a54a6⟩,
  ⟨1, 2, fill 0x142d142d147b170950570e134d38142d⟩,
  ⟨1, 3, fill 0x51f151f15057055754b400004e0a0507⟩,
  ⟨2, 3, fill 0x557055754f00000143f00000b9051a1⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3775


namespace Levine.ChartWalshPrice.SignedPivot5_3775

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3775 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3775
