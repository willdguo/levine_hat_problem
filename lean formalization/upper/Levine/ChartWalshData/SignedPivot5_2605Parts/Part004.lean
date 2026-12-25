import Levine.ChartWalshData.SignedPivot5_2605Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x9c0052006200d1,
  0x18c00990182]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1b101ac00640024, fill 0x2c017ea87d287828⟩,
  ⟨fill 0xf200ba019001f1, fill 0x6a2210a279042901⟩,
  ⟨fill 0x1d0008800b20190, fill 0x7c0476906f227904⟩,
  ⟨fill 0x10001d001600172, fill 0x70107c0475401322⟩], [
  ⟨0, 1, fill 0x658c178104e00da0⟩,
  ⟨0, 2, fill 0x50020da000001803⟩,
  ⟨0, 3, fill 0x380415f308241984⟩,
  ⟨1, 2, fill 0x15d902a811390d8a⟩,
  ⟨1, 3, fill 0x380415290d8a0da0⟩,
  ⟨2, 3, fill 0xd8a11391589⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2605
