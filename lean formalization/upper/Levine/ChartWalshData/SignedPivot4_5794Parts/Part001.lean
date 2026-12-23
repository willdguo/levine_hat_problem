import Levine.ChartWalshData.SignedPivot4_5794Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x1c001c00b900f800b6002600b20032]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x61006100fa006100f500c100e100c1, fill 0x5201520136c2520102097b017a457b01⟩,
  ⟨fill 0xfa00fa00610052005200f200a80052, fill 0x36c236c2520160426042494256806042⟩,
  ⟨fill 0x7800780028002800a8008000d00080, fill 0x78e078e07ec47ec4568028442e602844⟩,
  ⟨fill 0xd000e80014000000000000, fill 0x2e605090784c000000000000⟩,
  ⟨fill 0xd0000000000000, fill 0x2e60000000000000⟩], [
  ⟨0, 1, fill 0x50645064425c425c40e0286406622864⟩,
  ⟨0, 2, fill 0x125e125e492900d2423a094216886062⟩,
  ⟨0, 3, fill 0x1b1c428e0000000000000000⟩,
  ⟨0, 4, fill 0x2da000000000000⟩,
  ⟨1, 2, fill 0x52115211000002b142512989125b6889⟩,
  ⟨1, 3, fill 0x125e40ed40e0000000000000⟩,
  ⟨1, 4, fill 0x4251000000000000⟩,
  ⟨2, 3, fill 0x263423a000000000000⟩,
  ⟨2, 4, fill 0x4251000000000000⟩,
  ⟨3, 4, fill 0x2da000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5794 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794


namespace Levine.ChartWalshPrice.SignedPivot4_5794

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 5794 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5794
