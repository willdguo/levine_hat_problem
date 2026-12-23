import Levine.ChartWalshData.SignedPivot5_2867Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2867 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2867 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1ab01ab013b01a300b5011501330093,
  0x13b009b01a801a8]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x590059005100810051005100510051, fill 0x2b812b81540151115401540154015401⟩,
  ⟨fill 0x1fc01fc0074012401ea006a007c01fc, fill 0x12881288790868180c82188206881288⟩,
  ⟨fill 0x1e201e200620188014800c8006a0148, fill 0x7302730267026b806e847a8418826e84⟩,
  ⟨fill 0xd80158015800d8, fill 0x7a906e906e907a90⟩,
  ⟨fill 0xc80000, fill 0x7a840000⟩], [
  ⟨0, 1, fill 0x17421742457249e0448c50ac14a014a0⟩,
  ⟨0, 2, fill 0x16bc16bc514c481e44325012000050b2⟩,
  ⟨0, 3, fill 0x448c50ac440c502c⟩,
  ⟨0, 4, fill 0x44920000⟩,
  ⟨1, 2, fill 0x3e103e154b5417546b05290183114a0⟩,
  ⟨1, 3, fill 0x68512a5048710a7⟩,
  ⟨1, 4, fill 0xc910000⟩,
  ⟨2, 3, fill 0x408b408b0000408b⟩,
  ⟨3, 4, fill 0x408b0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2867 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2867
