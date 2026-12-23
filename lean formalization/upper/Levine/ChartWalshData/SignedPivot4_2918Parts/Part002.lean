import Levine.ChartWalshData.SignedPivot4_2918Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2918

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2918 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2918


namespace Levine.ChartWalshPrice.SignedPivot4_2918

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2918 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2918


namespace Levine.ChartWalshPrice.SignedPivot4_2918

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x5e00ac009c009b0098005800d5002500e400c400e2002200c4,
  0xeb]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d100d100d100110042001100d100d1001600f100d100d100d100d10019, fill 0x2241224122412241554167425541224122411e0a222122412241224122412ac1⟩,
  ⟨fill 0x820082008200420042005400940042008200d1008000a0003200a000940032, fill 0x1042104210426742674279480e4867421042224176247644661276440e486612⟩,
  ⟨fill 0x9400940094009400a000b0008200940054003400b40094009400820080005c, fill 0xe480e480e480e487644765010420e487948780c0e280e480e481042762406c8⟩,
  ⟨fill 0xa000a000a000700000000000600060007000b000c000c0000000c000000000, fill 0x7644764476440150000000000144014401507650770077000000770000000000⟩], [
  ⟨0, 1, fill 0x127412741274051c127412741116051c307c2164000000000668174027140668⟩,
  ⟨0, 2, fill 0x247624762476247603621169051c247611163310271427142702125c06482702⟩,
  ⟨0, 3, fill 0x140a140a140a036200000000140a0362216a1169063c065c0000065600000000⟩,
  ⟨1, 2, fill 0x1274127412742115116903621475211521150362300330032261114122412261⟩,
  ⟨1, 3, fill 0x563000011690000000000000000120b00000000⟩,
  ⟨2, 3, fill 0x3003300330030362000000001169036230031169123612560000125c00000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2918


namespace Levine.ChartWalshPrice.SignedPivot4_2918

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2918 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2918
