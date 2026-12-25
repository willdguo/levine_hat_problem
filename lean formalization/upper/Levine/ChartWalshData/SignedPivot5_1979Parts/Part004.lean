import Levine.ChartWalshData.SignedPivot5_1979Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1979

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1b0177004500b1,
  0x1de]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3101b101920172, fill 0x5501230110620922⟩,
  ⟨fill 0xa4007200510090, fill 0x6028672254411804⟩,
  ⟨fill 0x1f20190010800e0, fill 0x1122760411801940⟩,
  ⟨fill 0x18000a400c40108, fill 0x7600602861681180⟩], [
  ⟨0, 1, fill 0x660004bc58a01940⟩,
  ⟨0, 2, fill 0x25da1b500984⟩,
  ⟨0, 3, fill 0x6156222243811940⟩,
  ⟨1, 2, fill 0x1f91b501893⟩,
  ⟨1, 3, fill 0x4422000001a21940⟩,
  ⟨2, 3, fill 0x17d222200001117⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1979
