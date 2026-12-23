import Levine.ChartWalshData.SignedPivot3_1289Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 2 0

def blocks := masks 7 2 [
  0x4d004d00680032,
  0x34]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x22002200110031, fill 0x6742674255015425⟩,
  ⟨fill 0x51005100620048, fill 0x7b017b0149425180⟩,
  ⟨fill 0x74007400740056, fill 0x570857085708304a⟩,
  ⟨fill 0x600030, fill 0x2f240170⟩], [
  ⟨0, 1, fill 0x151c151c0d941122⟩,
  ⟨0, 2, fill 0x3115311500005050⟩,
  ⟨0, 3, fill 0x490201c2⟩,
  ⟨1, 2, fill 0x2596259606015050⟩,
  ⟨1, 3, fill 0x43080063⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1289
