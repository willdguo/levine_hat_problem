import Levine.ChartWalshData.SignedPivot4_3840Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3840 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3840 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcf00cf00cf00cf00cf00cf00cf00cf00ee00cd004c00cb00ea00c9009200b7,
  0xfc00bb]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x7100710071007100710071007100710071002200b100710071002200b900b1, fill 0x50015001500150015001500150015001500166020d0150015001660272810d01⟩,
  ⟨fill 0xea00ea00ea00ea00ea00ea00ea00ea002200710022003400fc003400fc0022, fill 0x4482448244824482448244824482448266025001660278085a8878085a886602⟩,
  ⟨fill 0xfc00fc00fc00fc00fc00fc00fc00fc003400fc00f400ea002200c000480040, fill 0x5a885a885a885a885a885a885a885a8878085a882508448266025d007aa40524⟩,
  ⟨fill 0xc000c000c000c000c000c000c000c000c000c00080004800c0000000900090, fill 0x5d005d005d005d005d005d005d005d005d005d0058247aa45d00000058305830⟩,
  ⟨fill 0xc00000000000000000, fill 0x5d000000000000000000⟩], [
  ⟨0, 1, fill 0x2588000050024d0138044558⟩,
  ⟨0, 2, fill 0x5002500250025002500250025002500250024d012cd400000000685d08280c6a⟩,
  ⟨0, 3, fill 0x5002500250025002500250025002500250024a5d000050025002000010a6406e⟩,
  ⟨0, 4, fill 0x50020000000000000000⟩,
  ⟨1, 2, fill 0x4d014d014d014d014d014d014d014d014d015002455400004d01640320314558⟩,
  ⟨1, 3, fill 0x48dd48dd48dd48dd48dd48dd48dd48dd681d5002000018011641000010a60000⟩,
  ⟨1, 4, fill 0x18010000000000000000⟩,
  ⟨2, 3, fill 0x148114811481148114811481148114813441160148034d014a1d000000004803⟩,
  ⟨2, 4, fill 0x48d50000000000000000⟩,
  ⟨3, 4, fill 0xc880000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3840 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840
