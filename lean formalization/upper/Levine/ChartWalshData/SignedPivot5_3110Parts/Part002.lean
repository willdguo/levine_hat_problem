import Levine.ChartWalshData.SignedPivot5_3110Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3110 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3110


namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3110 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3110


namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0xac00ac00ac00ac00ac0149017801e600f6011300e3013700a601e6013501f4,
  0x19b01ea00aa01690158]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xa200a200a200a200a200a200d101a2012200d100b40011006a002201220051, fill 0x64026402640264026402640256413022320256417a0855411882662232025461⟩,
  ⟨fill 0x134013401340134013400b4012200c800c8013400c800a200e801b400d100a2, fill 0x2c082c082c082c082c087a0832027c807c802c087c8064027cc42e2856416402⟩,
  ⟨fill 0x1a001a001a001a001a000d100b4012001a000c801a000c8013400c800c80134, fill 0x5644564456445644564456417a08546456447c8056447c802c087c807c802c08⟩,
  ⟨fill 0xc800c800c800c800c8000000c80000000001220000013401400000000000c8, fill 0x7c807c807c807c807c8000007c8000000000320200002c085500000000007c80⟩], [
  ⟨0, 1, fill 0x4c804c804c804c804c80462134801434170428021714348019084c8034803480⟩,
  ⟨0, 2, fill 0x3480348034803480348063282802348034801b281c8228021c340d3c163d6482⟩,
  ⟨0, 3, fill 0x193c193c193c193c193c00001b2800000000348000004c801c34000000000000⟩,
  ⟨1, 2, fill 0x6482648264826482648264820000332a332a00001b28180d0d024436323a4c80⟩,
  ⟨1, 3, fill 0x162500000000000000004c80140a000000001919⟩,
  ⟨2, 3, fill 0x1739000000001c34000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3110


namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3110 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3110
