import Levine.ChartWalshData.SignedPivot4_1006Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_1006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x8e], 7, ![
    ⟨extendPacket8 0x71, extendPacket8 0x5001⟩,
    ⟨extendPacket8 0xf2, extendPacket8 0x6a02⟩,
    ⟨extendPacket8 0xc4, extendPacket8 0x7448⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x50⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x500⟩,
    ⟨extendPacket8 0xa8, extendPacket8 0x76e0⟩], [
    ⟨8, [
      ⟨extendPacket8 0x61, extendPacket8 0x9, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x41, extendPacket8 0x19, extendPacket8 0x55⟩,
      ⟨extendPacket8 0x83, extendPacket8 0x3, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0xe2, extendPacket8 0xa, extendPacket8 0x6006⟩,
      ⟨extendPacket8 0xa3, extendPacket8 0x13, extendPacket8 0x2211⟩,
      ⟨extendPacket8 0xc2, extendPacket8 0x1a, extendPacket8 0x2244⟩], [
      ⟨0, 1, extendPacket8 0x720a⟩,
      ⟨0, 2, extendPacket8 0x2052⟩,
      ⟨1, 3, extendPacket8 0x222⟩,
      ⟨1, 4, extendPacket8 0x78⟩,
      ⟨2, 3, extendPacket8 0x1051⟩,
      ⟨3, 4, extendPacket8 0x78⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xb5, extendPacket8 0x5, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x47, extendPacket8 0x7, extendPacket8 0xa41⟩,
      ⟨extendPacket8 0x26, extendPacket8 0xe, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x51, extendPacket8 0x11, extendPacket8 0x5050⟩,
      ⟨extendPacket8 0xe4, extendPacket8 0x14, extendPacket8 0x6018⟩], [
      ⟨0, 1, extendPacket8 0x1a09⟩,
      ⟨0, 2, extendPacket8 0x7578⟩,
      ⟨0, 4, extendPacket8 0x507a⟩,
      ⟨1, 2, extendPacket8 0x550⟩,
      ⟨1, 3, extendPacket8 0xa20⟩,
      ⟨1, 4, extendPacket8 0x6001⟩,
      ⟨2, 3, extendPacket8 0x1501⟩,
      ⟨2, 4, extendPacket8 0x78⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1006
