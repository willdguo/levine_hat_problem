import Levine.ChartWalshData.SignedPivot4_1284Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1284 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1284 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcf00cf00cf00cf00cf00cf00cf00e900a900e500b500a50055005400c300c1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x39003900390039003900390039009a00520012009200520052005200b10012, fill 0x2a812a812a812a812a812a812a815ac260426662254260426042604216216662⟩,
  ⟨fill 0x64006400640064006400640064006400a400c8000800310031000800240024, fill 0x7e087e087e087e087e087e087e087e083b083a807f80550155017f8078287828⟩,
  ⟨fill 0x8800880088008800880088008800e80031002400e00008000800d000c800c8, fill 0x3ca03ca03ca03ca03ca03ca03ca03ad05501782845507f807f8045043a803a80⟩,
  ⟨fill 0xe00000000000e00080008000000000, fill 0x45500000000045504320432000000000⟩], [
  ⟨0, 1, fill 0xda00da00da00da00da00da00da022704041283841580000618000001a802a81⟩,
  ⟨0, 2, fill 0xf080f080f080f080f080f080f08632820d82a90618041580000618018282829⟩,
  ⟨0, 3, fill 0x61806180618000000000⟩,
  ⟨1, 2, fill 0xa810a810a810a810a810a810a81434261802222214e410a2222632812212222⟩,
  ⟨1, 3, fill 0x11c200000000410a468a650c00000000⟩,
  ⟨2, 3, fill 0x11c20000000021492407078000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1284 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284
