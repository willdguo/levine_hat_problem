import Levine.ChartWalshData.SignedPivot4_4071Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x4a00490088008700070046004200120073004100c1,
  0x49007400520012]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xd100d100d100d100d1001100a2001100d100e5001100110004002500040004, fill 0x49414941494149414941554170025541494131495541554178782d4978787878⟩,
  ⟨fill 0xa200a200a200a200a200340034006200a200960062003400e10088008800c8, fill 0x70027002700270027002780878086c027002080a6c0278084931698069806380⟩,
  ⟨fill 0x340034003400340034006200d1003400480088008800880048009600d100a1, fill 0x780878087808780878086c024941780875806980698069807580080a49414331⟩,
  ⟨fill 0xc000c000c000c000c000000048000000f400c0000000000000003000000000, fill 0x1c001c001c001c001c0000007580000064081c00000000000000007000000000⟩,
  ⟨fill 0xe000000000, fill 0x1c6400000000⟩], [
  ⟨0, 1, fill 0x5a085a085a085a085a084e0252015a0851881580498849805380005e09474111⟩,
  ⟨0, 2, fill 0x4e024e024e024e024e025a0800004e02140a140a4e025a08411101d429826180⟩,
  ⟨0, 3, fill 0x5a085a085a085a085a080000520100004582018a000000000000000000000000⟩,
  ⟨0, 4, fill 0x18a00000000⟩,
  ⟨1, 2, fill 0x5481548154815481548154815380548105090f0847015303521a090d284c601a⟩,
  ⟨1, 3, fill 0x5a085a085a085a085a0800001b02000054811a88000000000000006100000000⟩,
  ⟨1, 4, fill 0x93200000000⟩,
  ⟨2, 3, fill 0x1a831a831a831a831a8300005a08000011031b02000000000000006100000000⟩,
  ⟨2, 4, fill 0x8b800000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4071 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071


namespace Levine.ChartWalshPrice.SignedPivot4_4071

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4071 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4071
