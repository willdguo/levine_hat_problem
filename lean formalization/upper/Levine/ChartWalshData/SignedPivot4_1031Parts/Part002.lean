import Levine.ChartWalshData.SignedPivot4_1031Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1031 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1031 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x4d004d006c00c90098004800c6006600c4006400c3009300c1005200820082,
  0x8d005d0059]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xb200b2007100f200390031003100710031007100c4002400f2007900310024, fill 0x4e024e0250014b022a8155015501500155015001554878284b022f8155017828⟩,
  ⟨fill 0x71007100f200c400b200b200b200b200f200f20008004800c4008400640031, fill 0x500150014b0255484e024e024e024e024b024b027f807a80554850487d285501⟩,
  ⟨fill 0xc400c400c4004800cc008400840008008400c400e0001200e000ba00480048, fill 0x5548554855487a802ac8504850487f80504855482d6066622d6031827a807a80⟩,
  ⟨fill 0x48004800480000005800a000e000c400e000e000000000000000a800f200f2, fill 0x7a807a807a8000007a8428602d6055482d602d6000000000000057e04b024b02⟩,
  ⟨fill 0xe80000000000e000000000000000000000000000000000, fill 0x52e0000000002d6000000000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x528042a458a058a0000058a00000097222220970105211864906⟩,
  ⟨0, 2, fill 0x5280528050025128000044f0445000004150000019832a80415912a813040000⟩,
  ⟨0, 3, fill 0x5408540850020000500208da08da000008da500200000000000020d813045105⟩,
  ⟨0, 4, fill 0x1a0400000000500200000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x500250025280432300d5540154a1000051a109601159282c4983000018030a08⟩,
  ⟨1, 3, fill 0x50025002513800000000000000000a2000004149000000000000000009855280⟩,
  ⟨1, 4, fill 0xa5800000000420900000000000000000000000000000000⟩,
  ⟨2, 3, fill 0x16011601133100000000000000000342000019910000000000002281190c0000⟩,
  ⟨2, 4, fill 0x34200000000000000000000000000000000⟩,
  ⟨3, 4, fill 0x199300000000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031


namespace Levine.ChartWalshPrice.SignedPivot4_1031

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1031 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1031
