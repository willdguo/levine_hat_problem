import Levine.ChartWalshData.SignedPivot5_3006Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_3006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3006 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3006


namespace Levine.ChartWalshPrice.SignedPivot5_3006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3006 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3006


namespace Levine.ChartWalshPrice.SignedPivot5_3006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0xe900e900e900e900b500d300d20072,
  0xac00ac]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xa200a200a200a200a200b4007901b1, fill 0x620262026202620262027c082b811105⟩,
  ⟨fill 0xb400b400b400b40008000800bc0134, fill 0x7c087c087c087c087f807f8003883808⟩,
  ⟨fill 0x1c001c001c001c001d000a200a200a2, fill 0x45044504450445044510620262026202⟩,
  ⟨fill 0x18801880188018800b401c001c801e0, fill 0x3b803b803b803b807c0845043a844540⟩,
  ⟨fill 0x1e00188, fill 0x45403b80⟩], [
  ⟨0, 1, fill 0x46a046a046a046a0657c03562a8031d2⟩,
  ⟨0, 2, fill 0x64a864a864a864a843ac46a0000071b0⟩,
  ⟨0, 3, fill 0x26d049b20282513a⟩,
  ⟨0, 4, fill 0x1158⟩,
  ⟨1, 2, fill 0x61606160616061604e28051822857061⟩,
  ⟨1, 3, fill 0x35603560356035627040a0a09d171b0⟩,
  ⟨1, 4, fill 0x3003⟩,
  ⟨2, 3, fill 0xd8443b842e02208⟩,
  ⟨2, 4, fill 0x6139⟩,
  ⟨3, 4, fill 0x413b4331⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3006


namespace Levine.ChartWalshPrice.SignedPivot5_3006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3006 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3006
