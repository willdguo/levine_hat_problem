import Levine.ChartWalshData.SignedPivot4_3652Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3652 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3652 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x5f005f009e00ad003d006c00b80061,
  0x3c]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x11001100d100d1002a001100d100ea, fill 0x55415541534153411982554153411f82⟩,
  ⟨fill 0x3400340034003400110034003400fc, fill 0x78087808780878085541780878080188⟩,
  ⟨fill 0x70007000b000a00068006000a00068, fill 0x3500350055005447cc4034405447cc4⟩,
  ⟨fill 0x800080004000400000008000400080, fill 0x5200520032003200000052003200520⟩,
  ⟨fill 0xc800c800c800c8000000c800c80000, fill 0x79807980798079800000798079800000⟩], [
  ⟨0, 1, fill 0x10dc0000000001b5⟩,
  ⟨0, 2, fill 0x14ac14ac12ac12a8116914a812b804a8⟩,
  ⟨0, 3, fill 0x10dc10dc10dc10dc000010dc10dc051d⟩,
  ⟨0, 4, fill 0x4700470027002740000047402640000⟩,
  ⟨1, 2, fill 0x180118011801180111b2180118010592⟩,
  ⟨1, 3, fill 0x18011801180118010000180118010592⟩,
  ⟨2, 3, fill 0x5c505c503c503c1000005c103d10592⟩,
  ⟨2, 4, fill 0x9680968096809680000096809680000⟩,
  ⟨3, 4, fill 0xd180d180b180b1c00000d1c0b0c0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652


namespace Levine.ChartWalshPrice.SignedPivot4_3652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3652 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3652
