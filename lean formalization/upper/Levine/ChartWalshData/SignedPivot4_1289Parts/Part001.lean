import Levine.ChartWalshData.SignedPivot4_1289Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1289 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1289 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xae00ae00ae00ae00ae00ae002e006c002c00880068002800640024002200c1]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x390039003900390039003900390039003900310039003900910091009100c4, fill 0x2a812a812a812a812a812a812a812a812a8155012a812a812d412d412d410648⟩,
  ⟨fill 0xfa00fa00fa00fa00fa00fa0064004800fa00fa006400fa0008005200c40008, fill 0x6782678267826782678267827e0879a0678267827e0867827f80604206487f80⟩,
  ⟨fill 0x640064006400640064006400a800a8006400640048008000c4000800080091, fill 0x7e087e087e087e087e087e0807c007c07e087e0879a0781006487f807f802d41⟩], [
  ⟨0, 1, fill 0xe480e480e480e480e480e4806c003c00e18160818e068100668618007800551⟩,
  ⟨0, 2, fill 0x692069206920692069206920e1a09b206c207521a4860ca0780604206480780⟩,
  ⟨1, 2, fill 0xae10ae10ae10ae10ae10ae10ab30a9b0ab115210a9328c90541215905610678⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1289 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
