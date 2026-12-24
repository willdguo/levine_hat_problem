import Levine.ChartWalshData.SignedPivot4_3316Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3316 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3316


namespace Levine.ChartWalshPrice.SignedPivot4_3316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3316 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3316


namespace Levine.ChartWalshPrice.SignedPivot4_3316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xac00ac00ac00ac00ac00ca0069005900e800d800d600c6003600a3001300f1]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x6a006a006a006a006a00b90062006a0074006a006200110008003100b100f4, fill 0x1f821f821f821f821f826b8160021f827e081f82600255417f80552114013f28⟩,
  ⟨fill 0x740074007400740074004800740074004800740008000800d400f400240008, fill 0x7e087e087e087e087e0879847e087e0879847e087f807f803f483f2878187f80⟩,
  ⟨fill 0x8800880088008800880088004800480088004800e000e000f00008000800c0, fill 0x3ea03ea03ea03ea03ea03ea0798479843ea079844744474447507f807f804724⟩,
  ⟨fill 0xa000a000a000a000a00000008000000000000000d400000000000000320000, fill 0x41404140414041404140000041200000000000003f4800000000000066120000⟩,
  ⟨fill 0xa8000000000000000000000000000000000000, fill 0x3ec0000000000000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x22b422b422b422b422b412e8606028840aa028e4600c037c4152439614144126⟩,
  ⟨0, 2, fill 0x23542354235423542354119401e02a1848d62a78606013800968037c140e4982⟩,
  ⟨0, 3, fill 0x6154000000000000606000000000000014140000⟩,
  ⟨0, 4, fill 0x60b4000000000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x42d442d442d442d442d403810b200a924a4a0af2690811694982412336020968⟩,
  ⟨1, 3, fill 0x6154000000000000210600000000000032850000⟩,
  ⟨1, 4, fill 0x2802000000000000000000000000000000000000⟩,
  ⟨2, 3, fill 0x410a410a410a410a410a000000000000000000004982000000000000240d0000⟩,
  ⟨2, 4, fill 0x4a2a000000000000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3316


namespace Levine.ChartWalshPrice.SignedPivot4_3316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3316 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3316
