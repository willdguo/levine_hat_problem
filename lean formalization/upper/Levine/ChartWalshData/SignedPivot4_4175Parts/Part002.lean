import Levine.ChartWalshData.SignedPivot4_4175Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4175 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4175 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x6e006e005e005a009100b300d70021,
  0x3c00fa00aa]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x3900390039003900420019003100dc, fill 0x2b812b812b812b8164222ac154011d88⟩,
  ⟨fill 0xc200c200c200d400d400d4004200c2, fill 0x7c027c027c0262086208620864227c02⟩,
  ⟨fill 0xd400d400dc00c2000800c200e80039, fill 0x620862081d887c027f807c0264a42b81⟩,
  ⟨fill 0x31000000280000, fill 0x540100007ec00000⟩,
  ⟨fill 0xdc0000, fill 0x1d880000⟩], [
  ⟨0, 1, fill 0x625c625c0cac68264694680214202881⟩,
  ⟨0, 2, fill 0x686268622c266218120d623c00fa2c02⟩,
  ⟨0, 3, fill 0x7090000000000000⟩,
  ⟨0, 4, fill 0x44d40000⟩,
  ⟨1, 2, fill 0x2a752a7528a52a3100002a1500000c88⟩,
  ⟨1, 3, fill 0x6482000010850000⟩,
  ⟨1, 4, fill 0x44d40000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175


namespace Levine.ChartWalshPrice.SignedPivot4_4175

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4175 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4175
