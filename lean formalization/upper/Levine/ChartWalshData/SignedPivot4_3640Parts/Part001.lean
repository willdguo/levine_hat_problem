import Levine.ChartWalshData.SignedPivot4_3640Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x6f005d00cb005a0058005400c30072,
  0x6d]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xa200a200a200a200a200a200a200a2001900a200340019001900a200340034, fill 0x320232023202320232023202320232022ac1320278082ac12ac1320278087808⟩,
  ⟨fill 0x34003400340034003400340034003400a2009100a200bc00a200880008002a, fill 0x78087808780878087808780878087808320201413202538832022b807f801982⟩,
  ⟨fill 0x8800880088008800880088008800880034003400c0002a00bc003400c000d8, fill 0x2b802b802b802b802b802b802b802b8078087808570419825388780857042890⟩,
  ⟨fill 0xc8000000000000000000a20000, fill 0x2884000000000000000032020000⟩,
  ⟨fill 0x50000000000000000000000000, fill 0x310000000000000000000000000⟩,
  ⟨fill 0xe8000000000000000000000000, fill 0x28e0000000000000000000000000⟩], [
  ⟨0, 1, fill 0x2ab42ab42ab42ab42ab42ab42ab42ab43c08000052b4099216bc3c0803032890⟩,
  ⟨0, 2, fill 0x3c083c083c083c083c083c083c083c0836362a10320203ac36362a9131811c82⟩,
  ⟨0, 3, fill 0x3c0800000000000000001a800000⟩,
  ⟨1, 2, fill 0x363636363636363636363636363636362a21017070880a912291361312083c08⟩,
  ⟨1, 3, fill 0x1b350000⟩,
  ⟨2, 3, fill 0x3480000000000000000023890000⟩,
  ⟨2, 4, fill 0x303000000000000000000000000⟩,
  ⟨2, 5, fill 0xc5000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3640 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3640 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640
