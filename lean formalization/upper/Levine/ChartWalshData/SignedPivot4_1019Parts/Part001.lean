import Levine.ChartWalshData.SignedPivot4_1019Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1019 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1019 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x1f001f006e001e00ec003500e400c40094006400f30093006300e1007100f1,
  0xee]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf200f200b2003900b200f200710031009100f200710024003100b200b200f2, fill 0x7a227a227f222a817f227a22500155014c417a225001782855017f227f227a22⟩,
  ⟨fill 0x6c006c002400f20024009100b200f200f2000800640048006400310071006c, fill 0x2a802a878287a2278284c417f227a227a227f807d287a807d285501500102a8⟩,
  ⟨fill 0x5800580080006c00c000f000c000c000f0008000c00012008000c000800058, fill 0x7a847a84191002a81c101c441c101c101c4419101c10666219101c1019107a84⟩,
  ⟨fill 0x4800000048000000a00000000000e000a0000000e000a000e00000, fill 0x7a8000007a8000001940000000001c40194000001c4019401c400000⟩], [
  ⟨0, 1, fill 0xad40ad4039002a80690184405501cd8185c0550055022220550055005500ad4⟩,
  ⟨0, 2, fill 0x2a802a802a80a7202a8485154c2588a588a0bc854ce2a840d8a0c415c4402a8⟩,
  ⟨0, 3, fill 0x1380000043800005192000000000e98519e00000d8a091159140000⟩,
  ⟨1, 2, fill 0xa720a7209e20ad50ce2588a59485489485106425944282c09410d8a51ce0a72⟩,
  ⟨1, 3, fill 0xa7200000a7200005c180000000003125c1400000c110d8a549e0000⟩,
  ⟨2, 3, fill 0xb4a00000e4a00000d8a000000000d8a0d8a00000d8a0d8a0d8a0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1019


namespace Levine.ChartWalshPrice.SignedPivot4_1019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1019 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1019
