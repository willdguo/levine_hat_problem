import Levine.ChartWalshData.SignedPivot4_244Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_244

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x5f005f005f005f005f005f005f005f002f002c006b00690019001800d200a2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5a005a005a005a005a005a005a005a005a003900e4005a005a003900e400e4, fill 0x1ac21ac21ac21ac21ac21ac21ac21ac21ac22ac16e481ac21ac22ac16e486e48⟩,
  ⟨fill 0xe400e400e400e400e400e400e400e400e400d200d200e400e4005a00080008, fill 0x6e486e486e486e486e486e486e486e486e48704270426e486e481ac27f807f80⟩,
  ⟨fill 0x98009800980098009800980098009800a800a800a800a8009800e400d200d2, fill 0x6a846a846a846a846a846a846a846a846a906a906a906a906a846e4870427042⟩,
  ⟨fill 0x480000000000c000000000, fill 0x7ca000000000162000000000⟩], [
  ⟨0, 1, fill 0x2284228422842284228422842284228422b060903300229022a4316430673053⟩,
  ⟨0, 2, fill 0x226922692269226922692269226922692269604a20c12269226905e4328432b0⟩,
  ⟨0, 3, fill 0x119200000000140a00000000⟩,
  ⟨1, 2, fill 0x2e302e302e302e302e302e302e302e302e320c1226902e302e320c122692269⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_244
