import Levine.ChartWalshData.SignedPivot4_441Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_441

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x4b008a00e3002200d4002200220022,
  0x5a003900780058]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x510051005100510051008400510051, fill 0x54015401540154015401702854015401⟩,
  ⟨fill 0x24002400a4008400b2005100840084, fill 0x78487848701870286e02540170287028⟩,
  ⟨fill 0x7200b200c800c8008400d800b20072, fill 0x67026e0276807680702876846e026702⟩,
  ⟨fill 0x3200b2000000b200000000, fill 0x66526e0200006e0200000000⟩], [
  ⟨0, 1, fill 0x64824c02441264827088640664826482⟩,
  ⟨0, 2, fill 0x70885808000022086482060170887088⟩,
  ⟨0, 3, fill 0x501852800000520400000000⟩,
  ⟨1, 2, fill 0x54815481060106015481220854815481⟩,
  ⟨1, 3, fill 0x528052800000520400000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_441
