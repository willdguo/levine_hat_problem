import Levine.ChartWalshData.SignedPivot4_5777Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x3e003e003e003e004c00d900f80074]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xc100c100c100c100c9005200610061, fill 0x494149414941494136c1620250415041⟩,
  ⟨fill 0x520052005200520080006100520052, fill 0x62026202620262021844504162026202⟩,
  ⟨fill 0x4000400040004000e8002000280008, fill 0x45004500450045062d001447ec47f80⟩,
  ⟨fill 0x70007000700070007800e000e80080, fill 0x5200520052005207aa01d5062d01844⟩,
  ⟨fill 0xa800a800a800a80000007000780000, fill 0x6680668066806680000005207aa00000⟩,
  ⟨fill 0xa800000000, fill 0x668000000000⟩], [
  ⟨0, 1, fill 0x9ca000000000000⟩,
  ⟨0, 2, fill 0x41aa41aa41aa41aa51400000406a1854⟩,
  ⟨0, 3, fill 0x40de40de40de40de4914420911c4588a⟩,
  ⟨0, 4, fill 0x1740174017401740000420940de0000⟩,
  ⟨1, 2, fill 0x420942094209420911cb117042090000⟩,
  ⟨1, 3, fill 0x4209420942094209000041ea00004209⟩,
  ⟨1, 4, fill 0x40de42090000⟩,
  ⟨2, 3, fill 0x5c405c405c405c4000015c018e01262⟩,
  ⟨2, 4, fill 0x667066706670667000005d102820000⟩,
  ⟨2, 5, fill 0x16100000000⟩,
  ⟨3, 4, fill 0x7130713071307130000058409c50000⟩,
  ⟨3, 5, fill 0x66700000000⟩,
  ⟨4, 5, fill 0x70600000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 5777 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 4 5777 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777
