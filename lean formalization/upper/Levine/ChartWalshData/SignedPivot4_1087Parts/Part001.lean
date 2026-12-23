import Levine.ChartWalshData.SignedPivot4_1087Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1087

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1087 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1087


namespace Levine.ChartWalshPrice.SignedPivot4_1087

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1087 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1087


namespace Levine.ChartWalshPrice.SignedPivot4_1087

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xef00cf00ae002d002c00e80068002800250064002400c300a20022]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x31003100310039003900ba0039003900390039003100f1000800e400510084, fill 0x5501550155012a812a813a822a812a812a812a81550173217f805e0850415b48⟩,
  ⟨fill 0xe400e400ba00b200ec003100e400b200e400ec0008000800e4000800e40008, fill 0x5e085e083a824502218855015e0845025e0821887f807f805e087f805e087f80⟩,
  ⟨fill 0x8000800e400ec00c800e400c000ec0060004000e40024004000b2000800b2, fill 0x7f807f805e08218859a05e0826202188054005105e087828051045027f804502⟩,
  ⟨fill 0xc000c000c000c0000000c0000000c000c800c000c0000000c000c0004000c0, fill 0x2620262026202620000026200000262059a02620262000002620262005102620⟩,
  ⟨fill 0xa00000, fill 0x23600000⟩], [
  ⟨0, 1, fill 0x78007801648052809b01618263005280cc023100000183a2720212200000332⟩,
  ⟨0, 2, fill 0x14722302219812210e18234205280528078019d20000078000000780⟩,
  ⟨0, 3, fill 0x16da16da1648248200001618000024c20b402490078000000f082c8210ea0780⟩,
  ⟨1, 2, fill 0x217321731221000028c314722a43000000000000272011610780000006300528⟩,
  ⟨1, 3, fill 0x34d234d21648000000001618000000000a9322c30f0800002a80090a15a1061a⟩,
  ⟨1, 4, fill 0x7800000⟩,
  ⟨2, 3, fill 0x65322d10000065300002291000000002a8000000780078005280780⟩,
  ⟨2, 4, fill 0x3180000⟩,
  ⟨3, 4, fill 0x54b0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1087


namespace Levine.ChartWalshPrice.SignedPivot4_1087

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1087 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1087
