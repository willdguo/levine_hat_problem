import Levine.ChartWalshData.SignedPivot5_397Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_397

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1ac003c011900c90079013601650125011300f1012501570135016500720012,
  0x1ac009800fb0099007901250125]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x5200da00da00d2005200b101d2005200b1005200d201d2019201d200b100a1, fill 0x66021c821c826302660250413222660250416602630232223242322250415045⟩,
  ⟨fill 0x640064006400e400640052008800b10064006400b1019001d0009800880088, fill 0x7808780878087d08780866027a805041780878085041542454447a847a807a80⟩,
  ⟨fill 0x180018001f900880180008801e400880088009800640064006401e400120052, fill 0x542054207e817a8054207a802c287a807a807a847808780878082c2866626602⟩,
  ⟨fill 0x1080000000001d0000001e0005201080160000000000000000001e0, fill 0x2ea00000000054440000545066022ea0515000000000000000005450⟩,
  ⟨fill 0x1d00000000000000000000000000000, fill 0x54440000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x5471556128e52a80556152802838528048622a247088708870882838424e4268⟩,
  ⟨0, 2, fill 0x7088581c22082928705c42682a8055100a0a08885114502450742a5452805280⟩,
  ⟨0, 3, fill 0x1a0500000000000000000000528060c4000000000000000000000000⟩,
  ⟨1, 2, fill 0x64131d0300002322650355142232426800000282606030623062223250555510⟩,
  ⟨1, 3, fill 0x188700000000000000000000550460c4000000000000000000000563⟩,
  ⟨1, 4, fill 0x5630000000000000000000000000000⟩,
  ⟨2, 3, fill 0x5630000056300000000016700000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_397


namespace Levine.ChartWalshPrice.SignedPivot5_397

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 397 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_397


namespace Levine.ChartWalshPrice.SignedPivot5_397

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 16) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_397


namespace Levine.ChartWalshPrice.SignedPivot5_397

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 397 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_397
