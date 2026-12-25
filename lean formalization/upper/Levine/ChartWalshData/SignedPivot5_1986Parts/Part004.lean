import Levine.ChartWalshData.SignedPivot5_1986Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1986

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x9e009e009e009e005e01a7007501f3,
  0x16d]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf100f100f100f100f1003100f100b1, fill 0x4c014c014c014c014c0155014c014d11⟩,
  ⟨fill 0x1a401a401a401a401640008000801e4, fill 0xe080e080e080e0817087f807f800f18⟩,
  ⟨fill 0xc800c800c800c800d001a400d000c8, fill 0x668066806680668019040e0819046680⟩,
  ⟨fill 0xc800a001a40000, fill 0x668018400e080000⟩], [
  ⟨0, 1, fill 0x46a046a046a046a046a01e2a036c46a0⟩,
  ⟨0, 2, fill 0xe2e0e2e0e2e0e2e000016e20df2061c⟩,
  ⟨0, 3, fill 0xe5619b84a960000⟩,
  ⟨1, 2, fill 0x4c274c274c274c2700000c6106014415⟩,
  ⟨1, 3, fill 0x45041b1041650000⟩,
  ⟨2, 3, fill 0x95b1a830bf30000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1986
