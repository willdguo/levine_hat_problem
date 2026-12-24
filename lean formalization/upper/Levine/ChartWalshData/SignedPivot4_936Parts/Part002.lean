import Levine.ChartWalshData.SignedPivot4_936Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 936 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_936


namespace Levine.ChartWalshPrice.SignedPivot4_936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 936 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_936


namespace Levine.ChartWalshPrice.SignedPivot4_936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9f009c003b008a0089003900a80038008600550062]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb100b100b100b100b1003100b1003900310052005a00b100b1003100d20071, fill 0x5c015c015c015c015c0155015c012a81550165421ac25c015c0155016c425621⟩,
  ⟨fill 0xd200d200d200d200d2005200d2006c00640064006c0052005a00d200b100e4, fill 0x6c426c426c426c426c4265426c4204887b087b08048865421ac26c425c017208⟩,
  ⟨fill 0xe400e400e400e400e400e400e400d200d200b1003900e400980008008800d2, fill 0x72087208720872087208720872086c426c425c012a81720876847f8076806c42⟩,
  ⟨fill 0x980000000000980000000000e400000000, fill 0x768400000000768400000000720800000000⟩], [
  ⟨0, 1, fill 0x70887088708870887088708870880da04c024c0106b47088149449a834806482⟩,
  ⟨0, 2, fill 0x6482648264826482648261266482249449a849a8309c648219aa0a2a1d0d6298⟩,
  ⟨0, 3, fill 0x208a0000000024090000000046a000000000⟩,
  ⟨1, 2, fill 0x54815481548154815481512554810da04521452206b454811d2903092d0e4691⟩,
  ⟨1, 3, fill 0x4830000000000000000000046a000000000⟩,
  ⟨2, 3, fill 0x240900000000140a00000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_936


namespace Levine.ChartWalshPrice.SignedPivot4_936

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 936 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_936
