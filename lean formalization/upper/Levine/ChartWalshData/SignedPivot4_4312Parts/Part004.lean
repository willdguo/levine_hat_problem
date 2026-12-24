import Levine.ChartWalshData.SignedPivot4_4312Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4312

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 2 0

def blocks := masks 8 2 [
  0xaf009d00480061]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x3100ea003100e2, fill 0x54013e8254014102⟩,
  ⟨fill 0xea003100ea00f4, fill 0x3e8254013e825f08⟩,
  ⟨fill 0x68007800680060, fill 0x7a847a907a840504⟩,
  ⟨fill 0x31, fill 0x5401⟩], [
  ⟨0, 1, fill 0x50dc50b8509c4115⟩,
  ⟨0, 2, fill 0x14ca5425148a4588⟩,
  ⟨0, 3, fill 0x4588⟩,
  ⟨1, 2, fill 0x544114ae54015501⟩,
  ⟨1, 3, fill 0x4416⟩,
  ⟨2, 3, fill 0x158a⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4312
