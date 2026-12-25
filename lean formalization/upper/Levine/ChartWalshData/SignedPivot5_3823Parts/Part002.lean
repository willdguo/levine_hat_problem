import Levine.ChartWalshData.SignedPivot5_3823Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3823 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3823 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x26002600260026002600260026002601660166002601660026002600520072,
  0x390019018b00eb00bb000b019a00fa00740054]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1e201e201e201e201e201e2016a01e201310131002200f900a201e200880088, fill 0x3822382238223822382238224ca2382205010501662224816d22382274807480⟩,
  ⟨fill 0x8800880088008800880088010000bc00a201e20100016a0088008801e20022, fill 0x74807480748074807480748050040ca86d22382250044ca27480748038226622⟩,
  ⟨fill 0x1c001c001c001c001c001c0003401c0003401740034003401c001c000d00034, fill 0x5e005e005e005e005e005e0078285e0078282d28782878285e005e000e107828⟩,
  ⟨fill 0x140000000880088008801400000000001f40000, fill 0x5500000074807480748055000000000026280000⟩], [
  ⟨0, 1, fill 0x1e141e141e141e141e141e1400001e1400000780000027201e141e142438302c⟩,
  ⟨0, 2, fill 0x34943494349434943494349457100d3807800000559013623494349400002432⟩,
  ⟨0, 3, fill 0x5028000000000000502814c80000000030260000⟩,
  ⟨1, 2, fill 0x391e391e391e391e391e391e5002192633413341500233412c0e380e07803494⟩,
  ⟨1, 3, fill 0x5002000032282669500214c80000000033140000⟩,
  ⟨2, 3, fill 0x1434000026633222143400000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3823 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3823
