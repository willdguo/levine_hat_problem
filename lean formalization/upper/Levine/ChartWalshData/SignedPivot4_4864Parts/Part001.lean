import Levine.ChartWalshData.SignedPivot4_4864Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xaf00af00af00af001d00fb006b00ba00e800e600560054004300a200f10041]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x710071007100710082007100d100710071007100710071007100b100c20082, fill 0x52015201520152013e2252010b015201520152015201520152010c4138263e22⟩,
  ⟨fill 0x820082008200820071008200940094002a0082004200820094005400a80080, fill 0x3e223e223e223e2252013e222028202818a23e2260623e2220287e6826805844⟩,
  ⟨fill 0x6800680068006800a000a000220082003c00a000a8008000a8008200710071, fill 0x78c078c078c078c05900590067223e2206a859002680584426803e2252015201⟩,
  ⟨fill 0xe000f800a0000000800000008000a000a00000, fill 0x5f04209059000000584400005844590059000000⟩,
  ⟨fill 0x60006800000000000000000042000000000000, fill 0x74078c000000000000000006062000000000000⟩,
  ⟨fill 0xa8000000000000000000000000000000000000, fill 0x2680000000000000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x5940594059405940594059400000207059405940504459040000112000005281⟩,
  ⟨0, 2, fill 0x1a161a161a161a1652451a520000502800001ac200001a920000096859405914⟩,
  ⟨0, 3, fill 0x208a1a48000043d0000043c0184870880000⟩,
  ⟨0, 4, fill 0xe14139400000000000000005054000000000000⟩,
  ⟨0, 5, fill 0x756000000000000000000000000000000000000⟩,
  ⟨1, 2, fill 0x52155215521552151a46525100000000000052c1000052910000414100001a82⟩,
  ⟨1, 3, fill 0x502800007088000020a00063225b0000⟩,
  ⟨1, 4, fill 0x20a0000000000000000000000000000000000000⟩,
  ⟨2, 3, fill 0x2630000221b0000220b48291ad00000⟩,
  ⟨2, 4, fill 0x403c520500000000000000000000000000000000⟩,
  ⟨3, 4, fill 0x4803000000000000000000005028000000000000⟩,
  ⟨4, 5, fill 0x230a000000000000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4864 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864


namespace Levine.ChartWalshPrice.SignedPivot4_4864

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 4864 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4864
