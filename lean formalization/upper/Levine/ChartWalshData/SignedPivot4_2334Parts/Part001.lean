import Levine.ChartWalshData.SignedPivot4_2334Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9f009f009f009f009f009f00de00da00e800b8003600540062001100f10011,
  0x6e006e]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x1100110011001100110011009100910011009100710071001100c2005400c2, fill 0x5541554155415541554155412341234155412341542154215541114279481142⟩,
  ⟨fill 0x540054005400540054005400d4005400d400d40040003400640064001100ec, fill 0x7948794879487948794879480f4879480f480f48012478287918791855417098⟩,
  ⟨fill 0xb000b000b000b000b000b000b0004200a000a0005400800080001100380011, fill 0x765076507650765076507650765067427644764479487600760055417fd05541⟩,
  ⟨fill 0xb000000000008000000000008000a800a8, fill 0x765000000000760000000000760009c409c4⟩,
  ⟨fill 0x80, fill 0x7600⟩], [
  ⟨0, 1, fill 0x247624762476247624762476247642761274247600003602360250650c725065⟩,
  ⟨0, 2, fill 0x21cc21cc21cc21cc21cc21cc05ee440803c805fa3602303831a8440804854408⟩,
  ⟨0, 3, fill 0x5e60000000030240000000015a110f00000⟩,
  ⟨0, 4, fill 0x146d⟩,
  ⟨1, 2, fill 0x5c505c505c505c505c505c521e7000011c321f30000143115a1066608880666⟩,
  ⟨1, 3, fill 0x3e70000000001ab0000000015a110f00000⟩,
  ⟨1, 4, fill 0x1486⟩,
  ⟨2, 3, fill 0x158600000000000000000000⟩,
  ⟨3, 4, fill 0xeb⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334


namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2334 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334


namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334


namespace Levine.ChartWalshPrice.SignedPivot4_2334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 2334 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2334
