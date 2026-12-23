import Levine.ChartWalshData.SignedPivot4_5422Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xed00ed003d00a3]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb900b9006a0021, fill 0x638163813e825411⟩,
  ⟨fill 0x88008800b900e4, fill 0x3784378463811718⟩,
  ⟨fill 0x48004800800008, fill 0x59a059a048047f80⟩,
  ⟨fill 0x980000, fill 0x37900000⟩], [
  ⟨0, 1, fill 0x50ea50ea05b845a0⟩,
  ⟨0, 2, fill 0x129c129c0000057e⟩,
  ⟨0, 3, fill 0x9cc0000⟩,
  ⟨1, 2, fill 0x42cb42cb00004477⟩,
  ⟨1, 3, fill 0x44ac0000⟩,
  ⟨2, 3, fill 0x48030000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5422
