import Levine.ChartWalshData.SignedPivot4_5089Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 5089 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 5089 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x6e006e006e006e006e006e002e004900680028004700260072005200120041]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xa200a200a200a200a200a200d100a2002a00d100d100d100d100d1004400a2, fill 0x7322732273227322732273224b01732218a24b014b014b014b014b0172387322⟩,
  ⟨fill 0x340034003400340034003400a2003400bc002a00e200a20034007400880034, fill 0x7928792879287928792879287322792812a818a279627322792873686b807928⟩,
  ⟨fill 0x6000600060006000600060003400d1006000bc0074003400a200e200d20088, fill 0xb040b040b040b040b040b0479284b010b0412a8736879287322796278326b80⟩,
  ⟨fill 0xc800e8000000000000000000000000, fill 0x61c06084000000000000000000000000⟩], [
  ⟨0, 1, fill 0xb540b540b540b540b540b5409680b410ac1425c033c09680332092628570b95⟩,
  ⟨0, 2, fill 0x968096809680968096809680362096803484856093603620938032c2a80093c⟩,
  ⟨0, 3, fill 0x1b50000000000000000000000000000⟩,
  ⟨1, 2, fill 0x362036203620362036203620b01036209420a940b950b810b950b95225d0336⟩,
  ⟨1, 3, fill 0x1b540a1000000000000000000000000⟩,
  ⟨2, 3, fill 0x40a1000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5089 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089
