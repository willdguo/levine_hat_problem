import Levine.ChartWalshData.SignedPivot4_714Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_714

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 714 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_714


namespace Levine.ChartWalshPrice.SignedPivot4_714

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 714 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_714


namespace Levine.ChartWalshPrice.SignedPivot4_714

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x4b004b004b004b00e900e600e4008400e3008200e1003400e100e200e100e2,
  0x4a005a005900d60034]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf100f100f100f100b200d100d1003100f1003100b2003100a400a400120071, fill 0x5c015c015c015c016e025c515c5155015c0155016e0255017018701866625431⟩,
  ⟨fill 0x84008400840084004c009200b2007200a4004400a4007200b2001100c800c8, fill 0x704870487048704806c86e526e02670270187948701867026e02555176807680⟩,
  ⟨fill 0x7200720072007200f100c800c8006000c8000800f1002400f1005200510032, fill 0x67026702670267025c0176807680016076807f805c0178285c01675254616632⟩,
  ⟨fill 0xe8000000000084009200b2000000000000000000000000, fill 0x76d00000000070486e526e02000000000000000000000000⟩], [
  ⟨0, 1, fill 0x64826482648264820d401688168831a044124c8254817088548120f2142d061a⟩,
  ⟨0, 2, fill 0x7088708870887088161006120f22055800000a0870886102648210f116881688⟩,
  ⟨0, 3, fill 0x10690000000020f2501843a0000000000000000000000000⟩,
  ⟨1, 2, fill 0x54815481548154810f2214191d29055806010601648251017088301806261411⟩,
  ⟨1, 3, fill 0x10f1528043a0000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_714


namespace Levine.ChartWalshPrice.SignedPivot4_714

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 714 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_714
