import Levine.ChartWalshData.SignedPivot4_3051Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xef001600b400e300e2003200220061]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x7900a10071003100710071001100f4, fill 0x29815011560155215601560155417e08⟩,
  ⟨fill 0xf400320008000800b4000800080008, fill 0x7e0866127f807f807d287f807f807f80⟩,
  ⟨fill 0x48000800a000c00008004000c00080, fill 0x7ca07f80054406047f80032006040524⟩,
  ⟨fill 0x60000000400060006000b000400060, fill 0x3400000032003400340055003200340⟩], [
  ⟨0, 1, fill 0xcb452ec062405540780063005340655⟩,
  ⟨0, 2, fill 0xd544276078007800648078007800780⟩,
  ⟨0, 3, fill 0x78007800780078007800780⟩,
  ⟨1, 2, fill 0xad45011053906490555031d06290548⟩,
  ⟨1, 3, fill 0x31d031d0780052d031d031d⟩,
  ⟨2, 3, fill 0x31d000007800780031d078007800780⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3051 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3051 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051
