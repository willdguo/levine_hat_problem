import Levine.ChartWalshData.SignedPivot4_3155Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3155

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 3 0

def blocks := masks 8 3 [
  0x2d009600940021002100a2007600d6,
  0x5e00fc00d80088]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x6a00f100620082008a00b40039008d, fill 0x1c8241016302774208c269282aa14389⟩,
  ⟨fill 0x740082000800940094004800880062, fill 0x7d0877427f80694869487a846ea46302⟩,
  ⟨fill 0xe80040004000080048006200740034, fill 0x6bc0050405047f807a8463027d08780c⟩,
  ⟨fill 0xb000b000000000000000500000, fill 0x1150115000000000000005100000⟩,
  ⟨fill 0xe00000, fill 0x14400000⟩], [
  ⟨0, 1, fill 0x9d504fc14140b9528a423530000600c⟩,
  ⟨0, 2, fill 0xd29459a0791095d28482a4400006172⟩,
  ⟨0, 3, fill 0x4166138500000000000008280000⟩,
  ⟨0, 4, fill 0x8280000⟩,
  ⟨1, 2, fill 0xcb640f9121a035708c2295911504119⟩,
  ⟨1, 3, fill 0x4405060e00000000000005630000⟩,
  ⟨1, 4, fill 0x14330000⟩,
  ⟨2, 3, fill 0x563158b00000000000018470000⟩,
  ⟨2, 4, fill 0x9170000⟩,
  ⟨3, 4, fill 0x150c0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3155
