import Levine.ChartWalshData.SignedPivot5_1173Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1173 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1173


namespace Levine.ChartWalshPrice.SignedPivot5_1173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1173 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1173


namespace Levine.ChartWalshPrice.SignedPivot5_1173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1ca009a01e5016500a501c300d300a5,
  0x1c9]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x15100590072007201b2005100f101b2, fill 0x44012a81660266027442550156217442⟩,
  ⟨fill 0xe400ec00510051009100e401e40091, fill 0x7b0804885501550156417b086a085641⟩,
  ⟨fill 0x72007200e400080108007201d20024, fill 0x660266027b087f806e80660274227848⟩,
  ⟨fill 0x1800118000001e40000000000000108, fill 0x12106e8400006a080000000000006e80⟩,
  ⟨fill 0xc00000000000000000000000000000, fill 0x3400000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x684439843e026a846f260362270⟩,
  ⟨0, 2, fill 0x68445e10919067943b862cc0c50⟩,
  ⟨0, 3, fill 0x440802fa00004c800000000000000a29⟩,
  ⟨0, 4, fill 0x44080000000000000000000000000000⟩,
  ⟨1, 2, fill 0x1170068446f20000245245c142712452⟩,
  ⟨1, 3, fill 0x41c30483000046f20000000000000000⟩,
  ⟨1, 4, fill 0x50b30000000000000000000000000000⟩,
  ⟨2, 3, fill 0x16410679000000000000000000000000⟩,
  ⟨2, 4, fill 0x7310000000000000000000000000000⟩,
  ⟨3, 4, fill 0x138a0000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1173


namespace Levine.ChartWalshPrice.SignedPivot5_1173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1173 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1173
