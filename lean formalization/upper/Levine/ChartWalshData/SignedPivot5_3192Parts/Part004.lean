import Levine.ChartWalshData.SignedPivot5_3192Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x6e006e006e006e009301b3017301d5,
  0x11d011d01bb]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x6a006a006a006a00110074017c00f1, fill 0x18821882188218825541790874885001⟩,
  ⟨fill 0x17c017c017c017c00940062016a016a, fill 0x74887488748874887c4867026a826a82⟩,
  ⟨fill 0x148014801480148010800d80148017c, fill 0xca00ca00ca00ca00d807a900ca07488⟩,
  ⟨fill 0x148, fill 0xca0⟩], [
  ⟨0, 1, fill 0xce00ce00ce00ce00da02a140ce00000⟩,
  ⟨0, 2, fill 0x16dd16dd16dd16dd0c5e236228920000⟩,
  ⟨0, 3, fill 0x5002⟩,
  ⟨1, 2, fill 0x1a831a831a831a830567296c24cc0ce0⟩,
  ⟨1, 3, fill 0x44d9⟩,
  ⟨2, 3, fill 0x1885⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3192
