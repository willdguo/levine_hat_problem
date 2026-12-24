import Levine.ChartWalshData.SignedPivot4_897Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 897 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_897


namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 897 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_897


namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9c009c009c009c009c009c009c00ca002a001a00a900350094006300e200a2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3900390039003900390039003900310039003900f200f200b1003100b10051, fill 0x2a812a812a812a812a812a812a8155012a812a817d027d024d2155014d215641⟩,
  ⟨fill 0xf200f200f200f200f200f200f200ac00ac00f20068005100f200e400080008, fill 0x7d027d027d027d027d027d027d021f881f887d027cc056417d0263187f807f80⟩,
  ⟨fill 0x88008800880088008800880088004800f2001800880008009000b200c000e0, fill 0x67a067a067a067a067a067a067a07c907d027f8467a07f8018247e121b301b60⟩,
  ⟨fill 0x40000000700000000000000000, fill 0x310000003440000000000000000⟩], [
  ⟨0, 1, fill 0x21fc21fc21fc21fc21fc21fc21fc44f229320b2405b005501824441203320360⟩,
  ⟨0, 2, fill 0x295e295e295e295e295e295e295e05aa09b80a720cc1051519d2415807800780⟩,
  ⟨0, 3, fill 0xb24000005500000000000000000⟩,
  ⟨1, 2, fill 0x288d288d288d288d288d288d288d452128e109710d120616097145c105610653⟩,
  ⟨1, 3, fill 0xb24000007800000000000000000⟩,
  ⟨2, 3, fill 0x303000003030000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_897


namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 897 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_897
