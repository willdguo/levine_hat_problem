import Levine.ChartWalshData.SignedPivot4_1139Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1139 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1139 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0x5c005c005c005c005c005c005c005c005c005c005c005c005c005c005c005c00e800980018009700e60066009500e4006400f200e20042002200f200f20091,
  0xdd00f40032]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x39003900390039003900390039003900390039003900390039003900390039003900390039005200d1007100b200d100f2003100d1003100d1006400310044, fill 0x2a812a812a812a812a812a812a812a812a812a812a812a812a812a812a812a812a812a812a8163424b4150217d024b41782255014b4155014b417d0855017d58⟩,
  ⟨fill 0x6400640064006400640064006400640064006400640064006400640064006400b200b200640008005200b2000800b20008000800640084008400f800080008, fill 0x7d087d087d087d087d087d087d087d087d087d087d087d087d087d087d087d087d027d027d087f8063427d027f807d027f807f807d086348634861c47f807f80⟩,
  ⟨fill 0xc800c800c800c800c800c800c800c800c800c800c800c800c800c800c800c800c000c800c000f00008008000f00084008000f000520008000800a800f000f0, fill 0x61906190619061906190619061906190619061906190619061906190619061901e1061901e101e447f801b301e4463481b301e4463427f807f8064e01e441e44⟩,
  ⟨fill 0x840000000000a0000000a00000000000a00000, fill 0x6348000000001b6000001b60000000001b600000⟩], [
  ⟨0, 1, fill 0x21d621d621d621d621d621d621d621d621d621d621d621d621d621d621d621d60e1021f40e76067529901170050c2148097105342142055029b2247105340665⟩,
  ⟨0, 2, fill 0x290c290c290c290c290c290c290c290c290c290c290c290c290c290c290c290c2c4a292e2c2c0780214a51c20550299229c00550299800002168214505500780⟩,
  ⟨0, 3, fill 0x5500000000005500000415a0000000005500000⟩,
  ⟨1, 2, fill 0x28a728a728a728a728a728a728a728a728a728a728a728a728a728a728a728a72a6128852a07037b09715069062b0971286b062b09710c210971251a0621054a⟩,
  ⟨1, 3, fill 0x32700000000031f000049800000000003150000⟩,
  ⟨2, 3, fill 0x780000000000780000000000000000007800000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139


namespace Levine.ChartWalshPrice.SignedPivot4_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1139 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1139
