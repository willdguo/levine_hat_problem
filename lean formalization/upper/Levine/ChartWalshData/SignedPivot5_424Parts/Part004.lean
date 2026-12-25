import Levine.ChartWalshData.SignedPivot5_424Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_424

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x12501250125012501e301a301f20012,
  0xa5]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x52005200520052006401f100080121, fill 0x6602660266026602780829017f802c45⟩,
  ⟨fill 0xf100f100f100f10008000801520108, fill 0x50015001500150017f807f801f020680⟩,
  ⟨fill 0x80008000800080052015201100052, fill 0x7f807f807f807f8066021f0279046602⟩,
  ⟨fill 0x800080008000800120018001800064, fill 0x52005200520052079107c207c207808⟩,
  ⟨fill 0x12001200120012000c0000000000000, fill 0x79107910791079100540000000000000⟩], [
  ⟨0, 1, fill 0x28020f0805340000⟩,
  ⟨0, 2, fill 0x4479447944794479000023e80f086918⟩,
  ⟨0, 3, fill 0x79007900790079028020d8a0c5c6492⟩,
  ⟨0, 4, fill 0x45894589458945890000000000000000⟩,
  ⟨1, 2, fill 0x50025002500250022458057923e80000⟩,
  ⟨1, 3, fill 0xf080c1125880611⟩,
  ⟨1, 4, fill 0x50025002500250020f08000000000000⟩,
  ⟨2, 3, fill 0xf080f080f080f0823e825880d8a2a80⟩,
  ⟨2, 4, fill 0x116911691169116907b0000000000000⟩,
  ⟨3, 4, fill 0xd8a0d8a0d8a0d8a0d8a000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_424
