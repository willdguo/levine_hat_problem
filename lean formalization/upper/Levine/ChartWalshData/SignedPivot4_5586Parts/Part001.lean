import Levine.ChartWalshData.SignedPivot4_5586Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf003f000f00cb003b0039008800260016003200120014005400070057008700c7,
  0xdb009b00f800a800780068]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x820082008200820082008200820082008200820082008200820082008200820011005900d40011001100110011002100340021006100510065006a00820059, fill 0x3202320232023202320232023202320232023202320232023202320232023202554120c1260855415541554155415431790854315e315f4126491282320220c1⟩,
  ⟨fill 0x940094009400940094009400940094009400940094009400940094009400940080002a00820034008000620062005200480004008200820056002800600082, fill 0x2c082c082c082c082c082c082c082c082c082c082c082c082c082c082c082c08546418823202790854646d026d026c727580787832023202140a7ee40b643202⟩,
  ⟨fill 0xc000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c00030007c00c0006200300034003400800062005200a800a800c0003c00480028, fill 0x5e645e645e645e645e645e645e645e645e645e645e645e645e645e645e645e6401700c885e646d0201707908790854646d026c722a802a805e64068875807ee4⟩,
  ⟨fill 0xa800a800a800a800a800a800a800a800a800a800a800a800a800a800a800a80000008000000000000000000000000000000000000000000000007800d40094, fill 0x2a802a802a802a802a802a802a802a802a802a802a802a802a802a802a802a80000054640000000000000000000000000000000000000000000074f026082c08⟩], [
  ⟨0, 1, fill 0x260026002600260026002600260026002600260026002600260026002600260001720ad417940f1601781b1c1b1c11640f1605522a802a80145405281318235c⟩,
  ⟨0, 2, fill 0x2600260026002600260026002600260026002600260026002600260026002600046e0ad432021b1c04640f160f16007215901158320a320a140a1494051c060a⟩,
  ⟨0, 3, fill 0x231c231c231c231c231c231c231c231c231c231c231c231c231c231c231c231c000000000000000000000000000000000000000000000000000002a416042556⟩,
  ⟨1, 2, fill 0x2a802a802a802a802a802a802a802a802a802a802a802a802a802a802a802a80054914812608151105491515158111311b1c14111b0d1a1905491122140a0549⟩,
  ⟨1, 3, fill 0x29162916291629162916291629162916291629162916291629162916291629160000054900000000000000000000000000000000000000000000000007122615⟩,
  ⟨2, 3, fill 0xa0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a000011430000000000000000000000000000000000000000000002a411160343⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5586 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 5586 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586
