import Levine.ChartWalshData.SignedPivot5_1630Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1630

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x16e016e016e009e007e00b601f600a5,
  0x9800d8]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x390039003901f100310031003900b2, fill 0x2a812a812a817001550155012a816202⟩,
  ⟨fill 0xb200b200b20172017200b200b20039, fill 0x62026202620247024702620262022a81⟩,
  ⟨fill 0x480048004800e40124000801d00018, fill 0x7e907e907e907d0858087f8025047f84⟩,
  ⟨fill 0x1a001a001a001d001c801d000c801a8, fill 0x24402440244025045a8025047aa05bc0⟩,
  ⟨fill 0x1880000, fill 0x5b900000⟩], [
  ⟨0, 1, fill 0x61f861f861f861f8528061f860ac42dc⟩,
  ⟨0, 2, fill 0x45624562456260a64944411e23480000⟩,
  ⟨0, 3, fill 0x26182618261861f80a0a61f8500222b5⟩,
  ⟨0, 4, fill 0x11640000⟩,
  ⟨1, 2, fill 0x5e905e905e941d55145606d2348411a⟩,
  ⟨1, 3, fill 0x26182618261861f8000061f800002324⟩,
  ⟨1, 4, fill 0x1ed0000⟩,
  ⟨2, 3, fill 0x21730000217300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1630
