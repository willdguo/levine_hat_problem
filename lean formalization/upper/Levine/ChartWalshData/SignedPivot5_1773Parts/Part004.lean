import Levine.ChartWalshData.SignedPivot5_1773Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1773

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1ac01ac01ac01c901a8017500370172,
  0x12a012a0058]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x3900390039017200390131005101f1, fill 0x2a812a812a8177022a81452154414c01⟩,
  ⟨fill 0xb200b200b201f100b200b201120124, fill 0x6e026e026e024c016e026e0276426808⟩,
  ⟨fill 0xec00ec00ec0180018001e401b00072, fill 0xe880e880e8818101810612818446722⟩,
  ⟨fill 0xc00068000001240000, fill 0x9207ec0000068080000⟩,
  ⟨fill 0x1c80000, fill 0x66800000⟩], [
  ⟨0, 1, fill 0x6e806e806e811700dd8603c26cc6482⟩,
  ⟨0, 2, fill 0x26622662266205a91a4864820ce8685c⟩,
  ⟨0, 3, fill 0x14d91512000028a60000⟩,
  ⟨0, 4, fill 0x6460000⟩,
  ⟨1, 2, fill 0x22e122e122e11ca81a4844350ce84c55⟩,
  ⟨1, 3, fill 0xdd8119100002a240000⟩,
  ⟨1, 4, fill 0x24090000⟩,
  ⟨2, 3, fill 0x19010000000000000000⟩,
  ⟨2, 4, fill 0x86b0000⟩,
  ⟨3, 4, fill 0x2a240000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1773
