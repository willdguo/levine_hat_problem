import Levine.ChartWalshData.SignedPivot5_2412Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2412 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2412


namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2412 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2412


namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0xe700e700e700340064003400b100d1,
  0x1b01ba015801da01ba]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0x3100310031003100f200b901a40124, fill 0x55015501550155017f0232810e081608⟩,
  ⟨fill 0xf200f200f2007200900072007a007a, fill 0x7f027f027f0267021804670218821882⟩,
  ⟨fill 0x124012401240124012401ac00b10031, fill 0x1608160816081608160871884d015501⟩,
  ⟨fill 0x1000100010000000160000000900090, fill 0x6e206e206e2000006f40000018041804⟩,
  ⟨fill 0x1080108, fill 0x11a011a0⟩,
  ⟨fill 0x1e801e8, fill 0x8c008c0⟩], [
  ⟨0, 1, fill 0x1e3c1b41218c10c41c60⟩,
  ⟨0, 2, fill 0x7d207d207d207121b41233200000000⟩,
  ⟨0, 3, fill 0x169a169a169a00000aad00001c601c60⟩,
  ⟨0, 5, fill 0xca41426⟩,
  ⟨1, 2, fill 0xf300f300f301d151a8322a500000528⟩,
  ⟨1, 3, fill 0x60106010601000019aa000000001879⟩,
  ⟨1, 4, fill 0x995⟩,
  ⟨1, 5, fill 0x8a4⟩,
  ⟨2, 3, fill 0x1a831a831a8300001307000005280528⟩,
  ⟨2, 5, fill 0x5280528⟩,
  ⟨3, 4, fill 0x1d301d3⟩,
  ⟨3, 5, fill 0x189b189b⟩,
  ⟨4, 5, fill 0x11170995⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2412


namespace Levine.ChartWalshPrice.SignedPivot5_2412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2412 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2412
