import Levine.ChartWalshData.SignedPivot5_1543Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1543

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x12c01a5016701c7019701e5006501e5,
  0x1cb016b013b0149014900c9]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x13100b200390139003900b2017200ba, fill 0x410164022a813e812a81640273221b82⟩,
  ⟨fill 0x1b2003100b200b201b2003901310039, fill 0x700255016402640270022a8141012a81⟩,
  ⟨fill 0xe4000800680168011000ec002400e4, fill 0x7b087f807ec06ac01404048878287b08⟩,
  ⟨fill 0x16001c001c800000068006801600000, fill 0x1540172068a000007ec07ec015400000⟩,
  ⟨fill 0x1c8000000000000, fill 0x68a0000000000000⟩], [
  ⟨0, 1, fill 0x5138259860e860e860e824f051382308⟩,
  ⟨0, 2, fill 0x4172000000006432000024f050c122f1⟩,
  ⟨0, 3, fill 0x51384599624000000000241951380000⟩,
  ⟨0, 4, fill 0x6240000000000000⟩,
  ⟨1, 2, fill 0x50c12222000024b9000024f041720382⟩,
  ⟨1, 3, fill 0x513846c824d800000000208a51020000⟩,
  ⟨1, 4, fill 0x30cc000000000000⟩,
  ⟨2, 3, fill 0x11b30000061300000000049311b30000⟩,
  ⟨2, 4, fill 0x140a000000000000⟩,
  ⟨3, 4, fill 0x60d000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1543
