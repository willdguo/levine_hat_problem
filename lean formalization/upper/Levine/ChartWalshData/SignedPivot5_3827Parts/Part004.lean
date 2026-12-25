import Levine.ChartWalshData.SignedPivot5_3827Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0xda012101e30053,
  0x1c800950125,
  0x1280098]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x174017400450045, fill 0x3e283e2828292829⟩,
  ⟨fill 0x8800f1013400f4, fill 0x6c8043013b2c6e2c⟩,
  ⟨fill 0x1c00088012000d0, fill 0x55006c8043401610⟩,
  ⟨fill 0x1a000d00088, fill 0x504016106c80⟩,
  ⟨fill 0x1480120, fill 0x39804340⟩], [
  ⟨0, 1, fill 0x550014c000000000⟩,
  ⟨0, 2, fill 0x4cd5124108880888⟩,
  ⟨0, 3, fill 0x68100000000⟩,
  ⟨1, 2, fill 0x1c19464013094609⟩,
  ⟨1, 3, fill 0x528012c04450⟩,
  ⟨1, 4, fill 0x11504290⟩,
  ⟨2, 3, fill 0x540113040e45⟩,
  ⟨2, 4, fill 0xb154604⟩,
  ⟨3, 4, fill 0x13044604⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3827
