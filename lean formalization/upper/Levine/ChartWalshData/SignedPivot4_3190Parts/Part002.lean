import Levine.ChartWalshData.SignedPivot4_3190Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3190 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3190 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x1100110011001100a200a2002200a2,
  0xf9007900790058]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x6200620062006200b100fc00d400b9, fill 0x63026302630263022d017aa805485281⟩,
  ⟨fill 0x240024002400240048006200110048, fill 0x78187818781878187a84630255417a84⟩,
  ⟨fill 0x8000800080008006200a80048006a, fill 0x7f807f807f807f80630207c07a841c82⟩,
  ⟨fill 0xb100b100b100b100000000006200a0, fill 0x2d012d012d012d010000000063027840⟩], [
  ⟨0, 1, fill 0x2985298529852985235a03d0000010c0⟩,
  ⟨0, 2, fill 0xc6c0c6c0c6c0c6c2a04231301520ac4⟩,
  ⟨0, 3, fill 0x64846484648464840000000000001886⟩,
  ⟨1, 2, fill 0x2919228c42682a80⟩,
  ⟨1, 3, fill 0x61866186618661860000000052041801⟩,
  ⟨2, 3, fill 0x51192885⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3190 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190
