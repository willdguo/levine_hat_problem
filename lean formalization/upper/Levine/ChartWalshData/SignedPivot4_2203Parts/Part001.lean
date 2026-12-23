import Levine.ChartWalshData.SignedPivot4_2203Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2203 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2203


namespace Levine.ChartWalshPrice.SignedPivot4_2203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2203 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2203


namespace Levine.ChartWalshPrice.SignedPivot4_2203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcf006f00ce006e009b007b001b009a007a0059005800570076005300520061]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x11001100110011001100110011001100110011001100110011001100110011009100990011001100110011001100910099006a0099001100510011005100e2, fill 0x554155415541554155415541554155415541554155415541554155415541554135414ac15541554155415541554135414ac118824ac155415461554154610702⟩,
  ⟨fill 0xe200e200e200e200e200e200e200e200e200e200e200e200e200e200e200e20062006a0062006a00f4007c007c00f4007c00f4006a00e200a200f400f400f4, fill 0x7020702070207020702070207020702070207020702070207020702070207026702188267021882190806880688190806881908188207020622190819081908⟩,
  ⟨fill 0xf400f400f400f400f400f400f400f400f400f400f400f400f400f400f400f40074007c0074007c00e2006a006a00e2006a001100f400880088008800880088, fill 0x1908190819081908190819081908190819081908190819081908190819081908790806887908068807021882188207021882554119081f801f801f801f801f80⟩,
  ⟨fill 0x88008800880088008800880088008800880088008800880088008800880088000000a8000000a8008800a800b8008800a800b800b800b4000000e200e20060, fill 0x1f801f801f801f801f801f801f801f801f801f801f801f801f801f801f801f8000001fc400001fc41f801fc41fd01f801fc41fd01fd018280000070207020164⟩,
  ⟨fill 0x700000000000000051, fill 0x1700000000000005461⟩], [
  ⟨0, 1, fill 0x13a013a013a013a013a013a013a013a013a013a013a013a013a013a013a013a0510812b4310814b40da014a414900da00ca411901854139816880d9015901594⟩,
  ⟨0, 2, fill 0xda00da00da00da00da00da00da00da00da00da00da00da00da00da00da00da045020cb4250214b413a014a4149013a012a4191818b20a0a06260a0a140a0000⟩,
  ⟨0, 3, fill 0xa0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0000140a0000140a0a0a140a140a0a0a140a0000000008b00000139015900329⟩,
  ⟨0, 4, fill 0x52800000000000010bc⟩,
  ⟨1, 2, fill 0x15a115a115a115a115a115a115a115a115a115a115a115a115a115a115a115a115a10ab515a114b415a114a4149015a10aa5185409901801142d060117120000⟩,
  ⟨1, 3, fill 0x10890000048304830000000000e7014d08b00000139013910923⟩,
  ⟨1, 4, fill 0x52800000000000004b6⟩,
  ⟨2, 3, fill 0x483000010891089000000000000000000000000000005190a0a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2203


namespace Levine.ChartWalshPrice.SignedPivot4_2203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2203 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2203
