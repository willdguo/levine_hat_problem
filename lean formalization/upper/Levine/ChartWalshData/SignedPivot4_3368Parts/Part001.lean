import Levine.ChartWalshData.SignedPivot4_3368Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0xee00ee00ee00db003a00b800d50064]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x110011001100110019001900110011, fill 0x55415541554155412ac12ac155415541⟩,
  ⟨fill 0xf400f400f400b400f400bc00080008, fill 0x5e085e085e0859085e0826887f807f80⟩,
  ⟨fill 0x600060006000a200c0008800c00060, fill 0x76007600760470226045e8426040760⟩,
  ⟨fill 0xc00000000000f40000, fill 0x2604000000005e080000⟩,
  ⟨fill 0x480000000000000000, fill 0x78800000000000000000⟩], [
  ⟨0, 1, fill 0x660066006600d9426240d940000037c⟩,
  ⟨0, 2, fill 0x16881688168813940e38258807901394⟩,
  ⟨0, 3, fill 0x22920000000007900000⟩,
  ⟨0, 4, fill 0x281c0000000000000000⟩,
  ⟨1, 2, fill 0x14d514d514d515952b0128b10f181155⟩,
  ⟨1, 3, fill 0x27040000⟩,
  ⟨2, 3, fill 0x2a900000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3368 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368


namespace Levine.ChartWalshPrice.SignedPivot4_3368

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 3368 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3368
